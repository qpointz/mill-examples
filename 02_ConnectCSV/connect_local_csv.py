"""Connect to Mill and query mounted local CSV data."""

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
        "Revenue by travel class (KPI)",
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
        "Revenue by route (top 10) (KPI)",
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
        "Revenue impact of delays (KPI)",
        """
        SELECT
          CASE WHEN d.`flight_instance_id` IS NULL THEN 'on_time' ELSE 'delayed' END AS `flight_status`,
          COUNT(*) AS `tickets`,
          AVG(tp.`total_price`) AS `avg_ticket_price`,
          SUM(tp.`total_price`) AS `total_revenue`
        FROM `skymill`.`bookings` b
        JOIN `skymill`.`ticket_prices` tp ON tp.`booking_id` = b.`id`
        LEFT JOIN `skymill`.`delays` d ON d.`flight_instance_id` = b.`flight_instance_id`
        GROUP BY CASE WHEN d.`flight_instance_id` IS NULL THEN 'on_time' ELSE 'delayed' END
        ORDER BY `total_revenue` DESC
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
