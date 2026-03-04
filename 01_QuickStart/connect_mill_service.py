
"""Mill in 10 seconds: connect and query."""

import os

from mill import connect
from tabulate import tabulate

url = os.getenv("MILL_URL", "grpc://localhost:9090")
sql = os.getenv("MILL_SQL", 'SELECT `id`, `city` FROM `skymill`.`cities` LIMIT 5')

with connect(url) as client:
    df = client.query(sql).to_pandas()
    print(f"Mill quick ping -> {url}")
    print("pandas DataFrame:")
    if df.empty:
        print("(no rows)")
    else:
        print(tabulate(df, headers="keys", tablefmt="rounded_outline", showindex=False))
