"""Connect to Mill and show pandas/Arrow/polars conversions."""

import os

from mill import connect
from tabulate import tabulate

url = os.getenv("MILL_URL", "http://localhost:8080/services/jet")
sql = os.getenv(
    "MILL_SQL",
    "SELECT `id`, `city`, `state` FROM `skymill`.`cities` ORDER BY `city` LIMIT 10",
)

with connect(url) as client:
    print(f"Mill endpoint -> {url}")
    print(f"Query -> {sql}")

    print("\n=== pandas DataFrame ===")
    pandas_df = client.query(sql).to_pandas()
    if pandas_df.empty:
        print("(no rows)")
    else:
        print(tabulate(pandas_df, headers="keys", tablefmt="rounded_outline", showindex=False))

    print("\n=== PyArrow Table ===")
    arrow_table = client.query(sql).to_arrow()
    print(f"rows={arrow_table.num_rows}, cols={arrow_table.num_columns}")
    arrow_preview = arrow_table.slice(0, 10).to_pandas()
    if arrow_preview.empty:
        print("(no rows)")
    else:
        print(tabulate(arrow_preview, headers="keys", tablefmt="rounded_outline", showindex=False))

    print("\n=== polars DataFrame ===")
    polars_df = client.query(sql).to_polars()
    if polars_df.height == 0:
        print("(no rows)")
    else:
        print(polars_df)
