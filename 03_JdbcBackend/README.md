# JDBC Backend with H2 Init Script

Use Mill JDBC backend with in-memory H2 initialized from packaged SQL data.

If needed:

```bash
cd 03_JdbcBackend
```

Assume your current directory is `03_JdbcBackend/`.

## Objective

1. Start Mill with JDBC backend over H2 in-memory database
2. Initialize schema/data from `data/skymill/skymill.sql` using JDBC `INIT=RUNSCRIPT`
3. Run `connect_jdbc_backend.py` and query `SKYMILL` tables

## Prerequisites

1. **Python 3.10+**
   - Check:
     ```bash
     python --version
     ```

2. **`pip`**
   - Check:
     ```bash
     pip --version
     ```

3. **Docker**
   - Check:
     ```bash
     docker --version
     ```
   - Make sure Docker Desktop / Docker Engine is running before the next step.

4. **Packaged SQL seed script**
   - SQL file is available at `../data/skymill/skymill.sql`
   - It is mounted into the container at `/data/skymill/skymill.sql`
   - Mill JDBC config uses `INIT=RUNSCRIPT` to initialize H2 from that script

## Install Python package

```bash
pip install -r requirements.txt
```

## Start Mill in Docker

This starts Mill with config from `/config/application.yml` and JDBC backend settings defined there.

Quick option (recommended):

### Linux/macOS

```bash
./run-mill.sh
```

### Windows PowerShell

```powershell
.\run-mill.bat
```

Equivalent explicit Docker command:

### Linux/macOS

```bash
docker run --rm \
  -p "8080:8080" -p "9090:9090" \
  -v "$(pwd)/../data:/data:ro" \
  -v "$(pwd)/config:/config:ro" \
  --name mill-jdbc-h2 \
  qpointz/mill-service-samples:0.8.0
```

### Windows PowerShell

```powershell
docker run --rm `
  -p "8080:8080" -p "9090:9090" `
  -v "${PWD}/../data:/data:ro" `
  -v "${PWD}/config:/config:ro" `
  --name mill-jdbc-h2 `
  qpointz/mill-service-samples:0.8.0
```

Keep this terminal running.

## Run the Python example

Open a second terminal in `03_JdbcBackend/` and run:

```bash
python connect_jdbc_backend.py
```

Expected output is similar to:

```text
Mill endpoint -> http://localhost:8080/services/jet

=== Cities sample ===
+--------+----------------+--------------+
| ID     | CITY           | STATE        |
+========+================+==============+
| ...    | ...            | ...          |
+--------+----------------+--------------+

=== Bookings count ===
+----------------+
| BOOKINGS_COUNT |
+================+
| ...            |
+----------------+
```

## Optional overrides

### Linux/macOS

```bash
MILL_URL="http://localhost:8080/services/jet" \
MILL_SQL='SELECT COUNT(*) AS `N` FROM `SKYMILL`.`CITIES`' \
python connect_jdbc_backend.py
```

### Windows PowerShell

```powershell
$env:MILL_URL="http://localhost:8080/services/jet"
$env:MILL_SQL='SELECT COUNT(*) AS `N` FROM `SKYMILL`.`CITIES`'
python connect_jdbc_backend.py
```

## Data note

This example uses Mill JDBC backend and an in-memory H2 database.
The data is loaded from `data/skymill/skymill.sql` via JDBC URL `INIT=RUNSCRIPT`.
All Skymill data is fully fictional and synthetic, for demos/testing only.

Schema reference: https://docs.qpointz.io/latest/reference/skymill-schema/
