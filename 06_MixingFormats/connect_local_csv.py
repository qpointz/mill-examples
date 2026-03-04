"""Connect to Mill and query mixed CSV + Parquet + Excel data."""

import os

from mill import connect
from tabulate import tabulate

url = os.getenv("MILL_URL", "http://localhost:8080")
single_sql = os.getenv("MILL_SQL")

default_queries = [
    (
        "City sample",
        "SELECT `id`, `city`, `state` FROM `skymill`.`cities` ORDER BY `city` LIMIT 10",
    ),
    (
        "Revenue by travel class (Parquet table)",
        """
        SELECT
          tp.`travel_class`,
          COUNT(*) AS `tickets`,
          SUM(tp.`total_price`) AS `revenue`,
          AVG(tp.`total_price`) AS `avg_ticket_price`
        FROM `skymill`.`ticket_prices` tp
        GROUP BY tp.`travel_class`
        ORDER BY `revenue` DESC
        """,
    ),
    (
        "Revenue by route (CSV + Parquet join)",
        """
        SELECT
          oc.`city` AS `origin_city`,
          dc.`city` AS `destination_city`,
          COUNT(*) AS `bookings`,
          SUM(tp.`total_price`) AS `revenue`
        FROM `skymill`.`bookings` b
        JOIN `skymill`.`ticket_prices` tp
          ON tp.`booking_id` = b.`id`
        JOIN `skymill`.`flight_instances` fi
          ON fi.`id` = b.`flight_instance_id`
        JOIN `skymill`.`segments` s
          ON s.`id` = fi.`segment_id`
        JOIN `skymill`.`cities` oc
          ON oc.`id` = s.`origin`
        JOIN `skymill`.`cities` dc
          ON dc.`id` = s.`destination`
        GROUP BY oc.`city`, dc.`city`
        ORDER BY `revenue` DESC
        LIMIT 10
        """,
    ),
    (
        "Top cargo clients by shipment revenue (CSV + Parquet join)",
        """
        SELECT
          cc.`client_name`,
          ct.`name` AS `cargo_type`,
          COUNT(*) AS `shipments`,
          SUM(cs.`weight_kg`) AS `total_weight_kg`,
          SUM(cs.`revenue`) AS `total_revenue`
        FROM `skymill`.`cargo_shipments` cs
        JOIN `skymill`.`cargo_clients` cc
          ON cc.`id` = cs.`client_id`
        JOIN `skymill`.`cargo_types` ct
          ON ct.`id` = cs.`cargo_type_id`
        GROUP BY cc.`client_name`, ct.`name`
        ORDER BY `total_revenue` DESC
        LIMIT 10
        """,
    ),
    (
        "Cancelled flights by aircraft type (Excel + Parquet + CSV join)",
        """
        SELECT
          ait.`name` AS `aircraft_type`,
          COUNT(*) AS `cancelled_flights`,
          COUNT(DISTINCT cf.`id`) AS `cargo_flights_seen`
        FROM `skymill`.`cancellations` c
        JOIN `skymill`.`flight_instances` fi
          ON fi.`id` = c.`flight_instance_id`
        JOIN `skymill`.`aircraft` a
          ON a.`id` = fi.`aircraft_id`
        JOIN `skymill`.`aircraft_types` ait
          ON ait.`id` = a.`aircraft_type_id`
        LEFT JOIN `skymill`.`cargo_flights` cf
          ON cf.`aircraft_id` = a.`id`
        GROUP BY ait.`name`
        ORDER BY `cancelled_flights` DESC
        LIMIT 10
        """,
    ),
]

with connect(url) as client:
    print(f"Mill endpoint -> {url}")

    queries = [("Custom query from MILL_SQL", single_sql)] if single_sql else default_queries

    for title, sql in queries:
        df = client.query(sql).to_pandas()
        print(f"\n=== {title} ===")
        if df.empty:
            print("(no rows)")
        else:
            print(tabulate(df, headers="keys", tablefmt="rounded_outline", showindex=False))
