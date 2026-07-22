# Mixing Formats (CSV + Parquet + Excel)

Use packaged Skymill data from CSV, Parquet, and Excel, run Mill with Docker, and query it from Python.

If needed:

```bash
cd 06_MixingFormats
```

Assume your current directory is `06_MixingFormats/`.

## Objective

1. Start Mill with the Flow backend over mixed file formats
2. Run `connect_local_csv.py` and execute joins that use CSV, Parquet, and Excel tables together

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

4. **Packaged mixed data**
   - CSV files are under `data/skymill/csv/`
   - Parquet files are under `data/skymill/parquet/`
   - Excel files are under `data/skymill/excel/`
   - This example reads all three formats in one schema (`skymill`)

## Install Python package

```bash
pip install -r requirements.txt
```

## Start Mill in Docker

This starts Mill with config from `/config/application.yml`, which points to `/config/local-csv-source.yaml`.
That source descriptor reads files from `/data/skymill`, with CSV, Parquet, and Excel readers.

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

Open a second terminal in `06_MixingFormats/` and run:

```bash
python connect_local_csv.py
```

Expected output is similar to:

```text
Mill endpoint -> http://localhost:8080
=== Cancelled flights by aircraft type (Excel + Parquet + CSV join) ===
+----------------+-------------------+--------------------+
| aircraft_type  | cancelled_flights | cargo_flights_seen |
+================+===================+====================+
| ...            | ...               | ...                |
+----------------+-------------------+--------------------+
```

## Table Mapping

The source descriptor mixes formats in one schema:

| Format | Tables |
|---|---|
| CSV | `cities`, `segments`, `bookings`, `cargo_clients`, `cargo_types` |
| Parquet | `ticket_prices`, `flight_instances`, `cargo_shipments`, `cargo_flights` |
| Excel | `aircraft`, `aircraft_types`, `cancellations` |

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

You are querying packaged mixed data from:
- `data/skymill/csv/`
- `data/skymill/parquet/`
- `data/skymill/excel/`

Table mappings are listed above; the source of truth is `config/local-csv-source.yaml`.
If you want to customize backend behavior or source mapping, use:
- Flow backend docs: https://docs.qpointz.io/latest/backends/flow/
- Source config reference: https://docs.qpointz.io/latest/sources/
