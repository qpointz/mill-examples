# Connect Existing CSV Data

Use the packaged CSV data, run Mill with Docker, and query it from Python.

If needed:

```bash
cd 02_ConnectCSV
```

Assume your current directory is `02_ConnectCSV/`.

## Objective

1. Start Mill with the Flow backend over local CSV files
2. Run `connect_local_csv.py` and see rows from `skymill.cities`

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

4. **Packaged CSV data**
   - CSV files are already available under `data/skymill/csv/`
   - This example is about reusing and querying that local CSV data
   - The table name comes from the filename (for example `cities.csv` -> table `cities`)

## Install Python package

```bash
pip install -r requirements.txt
```

## Start Mill in Docker

This starts Mill with config from `/config/application.yml`, which points to `/config/local-csv-source.yaml`.
That source descriptor reads files from `/data/skymill/csv`.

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
  --name mill-local-csv \
  qpointz/mill-service-samples:0.8.0
```

### Windows PowerShell

```powershell
docker run --rm `
  -p "8080:8080" -p "9090:9090" `
  -v "${PWD}/../data:/data:ro" `
  -v "${PWD}/config:/config:ro" `
  --name mill-local-csv `
  qpointz/mill-service-samples:0.8.0
```

Keep this terminal running.

## Run the Python example

Open a second terminal in `02_ConnectCSV/` and run:

```bash
python connect_local_csv.py
```

Expected output is similar to:

```text
Mill endpoint -> http://localhost:8080/services/jet
skymill.cities:
+--------+-----------+----------------+
| id     | city      | country_code   |
+========+===========+================+
| ...    | ...       | ...            |
+--------+-----------+----------------+
```

## Table-to-Glob Mapping

The source descriptor maps each table to a CSV file using `type: glob` mappings:

| Table | Glob pattern |
|---|---|
| `cities` | `cities.csv` |
| `segments` | `segments.csv` |
| `aircraft_types` | `aircraft_types.csv` |
| `aircraft` | `aircraft.csv` |
| `passenger` | `passenger.csv` |
| `flight_instances` | `flight_instances.csv` |
| `cargo_flights` | `cargo_flights.csv` |
| `bookings` | `bookings.csv` |
| `ticket_prices` | `ticket_prices.csv` |
| `loyalty_earnings` | `loyalty_earnings.csv` |
| `delays` | `delays.csv` |
| `cancellations` | `cancellations.csv` |
| `ratings` | `ratings.csv` |
| `countries` | `countries.csv` |
| `cargo_clients` | `cargo_clients.csv` |
| `cargo_types` | `cargo_types.csv` |
| `cargo_shipments` | `cargo_shipments.csv` |

## Optional overrides

### Linux/macOS

```bash
MILL_URL="http://localhost:8080/services/jet" \
MILL_SQL='SELECT COUNT(*) AS `n` FROM `skymill`.`cities`' \
python connect_local_csv.py
```

### Windows PowerShell

```powershell
$env:MILL_URL="http://localhost:8080/services/jet"
$env:MILL_SQL='SELECT COUNT(*) AS `n` FROM `skymill`.`cities`'
python connect_local_csv.py
```

## Data note

You are querying packaged local CSV data from `data/skymill/csv/`.
Table-to-glob mappings are listed above; the source of truth is `config/local-csv-source.yaml`.
If you want to customize backend behavior or source mapping, use:
- Flow backend docs: https://docs.qpointz.io/latest/backends/flow/
- Source config reference: https://docs.qpointz.io/latest/sources/
