"""Connect to Mill and query JDBC-backed H2 data."""

import os

from mill import connect
from tabulate import tabulate

url = os.getenv("MILL_URL", "http://localhost:8080/services/jet")
single_sql = os.getenv("MILL_SQL")

default_queries = [
    (
        "Cities sample",
        "SELECT `ID`, `CITY`, `STATE` FROM `SKYMILL`.`CITIES` ORDER BY `CITY` LIMIT 10",
    ),
    (
        "Bookings count",
        "SELECT COUNT(*) AS `BOOKINGS_COUNT` FROM `SKYMILL`.`BOOKINGS`",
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
