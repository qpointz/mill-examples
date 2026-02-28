# Hello Mill

Tiny first step: run Mill with Docker, then fetch one row from Python.

If needed:

```bash
cd 01_QuickStart
```

Assume your current directory is `01_QuickStart/`.

## Objective

1. Start a local Skymill demo service in Docker
2. Run `connect_mill_service.py` to verify connectivity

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

## Install Python package

```bash
pip install -r requirements.txt
```

## Start Skymill in Docker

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

```bash
docker run -ti --rm -p "8080:8080" -p "9090:9090" --name mill qpointz/mill-service-samples:v0.6.1 
```

Keep this terminal running.

## Run the Python example

Open a second terminal in `01_QuickStart/` and run:

```bash
python connect_mill_service.py
```

Expected output is similar to:

```text
Mill quick ping -> http://localhost:8080/services/jet
pandas DataFrame:
+-------------+-------------+
| id          | city        |
+=============+=============+
| ...         | ...         |
+-------------+-------------+
```

## Optional overrides

### Linux/macOS

```bash
MILL_URL="http://localhost:8080/services/jet" \
MILL_SQL='SELECT "id", "city" FROM "skymill"."cities" LIMIT 1' \
python connect_mill_service.py
```

### Windows PowerShell

```powershell
$env:MILL_URL="http://localhost:8080/services/jet"
$env:MILL_SQL='SELECT "id", "city" FROM "skymill"."cities" LIMIT 1'
python connect_mill_service.py
```

## Data note

This example uses the `skymill` schema.
All Skymill data is fully fictional and synthetic, for demos/testing only.

Schema reference: https://docs.qpointz.io/latest/reference/skymill-schema/
