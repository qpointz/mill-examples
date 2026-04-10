# DataFrames Example (pandas + PyArrow + polars)

Reuse local CSV-backed Mill setup and demonstrate DataFrame conversion with
`mill-py` into pandas, PyArrow, and polars.

If needed:

```bash
cd 05_DataframesExample
```

Assume your current directory is `05_DataframesExample/`.

## Objective

1. Start Mill with Flow backend over local CSV files
2. Run `connect_dataframes.py`
3. See the same query materialized as pandas, PyArrow, and polars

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
   - This example queries that local data through Mill

## Install Python package

```bash
pip install -r requirements.txt
```

## Start Mill in Docker

This starts Mill with config from `/config/application.yml`, which points to
`/config/local-csv-source.yaml`.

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
  --name mill-dataframes \
  qpointz/mill-service-samples:0.8.0
```

### Windows PowerShell

```powershell
docker run --rm `
  -p "8080:8080" -p "9090:9090" `
  -v "${PWD}/../data:/data:ro" `
  -v "${PWD}/config:/config:ro" `
  --name mill-dataframes `
  qpointz/mill-service-samples:0.8.0
```

Keep this terminal running.

## Run the Python example

Open a second terminal in `05_DataframesExample/` and run:

```bash
python connect_dataframes.py
```

Expected output is similar to:

```text
Mill endpoint -> http://localhost:8080/services/jet
=== pandas DataFrame ===
...
=== PyArrow Table ===
...
=== polars DataFrame ===
...
```

## Optional overrides

### Linux/macOS

```bash
MILL_URL="http://localhost:8080/services/jet" \
MILL_SQL='SELECT `id`, `city` FROM `skymill`.`cities` LIMIT 5' \
python connect_dataframes.py
```

### Windows PowerShell

```powershell
$env:MILL_URL="http://localhost:8080/services/jet"
$env:MILL_SQL='SELECT `id`, `city` FROM `skymill`.`cities` LIMIT 5'
python connect_dataframes.py
```

## Data note

This example uses the `skymill` schema and shows conversions to multiple
DataFrame/table formats via `mill-py`.

Schema reference: https://docs.qpointz.io/latest/reference/skymill-schema/
