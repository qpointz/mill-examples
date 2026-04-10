# Java JDBC Client

Use a Java client application to connect to Mill service through the Mill JDBC driver.

If needed:

```bash
cd 04_JavaClient
```

Assume your current directory is `04_JavaClient/`.

## Objective

1. Connect Java client to Mill service over JDBC
2. Run multiple baseline queries against `skymill` schema
3. Print results directly in the console

## Prerequisites

1. **Java 21+**
   - Check:
     ```bash
     java --version
     ```

2. **Docker**
   - Check:
     ```bash
     docker --version
     ```
   - Make sure Docker Desktop / Docker Engine is running before the next step.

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

### Linux/macOS

```bash
docker run -ti --rm \
  -p "8080:8080" -p "9090:9090" \
  -v "$(pwd)/../data:/data:ro" \
  -v "$(pwd)/config:/config:ro" \
  --name mill-local-csv \
  qpointz/mill-service-samples:0.8.0
```

### Windows PowerShell

```powershell
docker run -ti --rm `
  -p "8080:8080" -p "9090:9090" `
  -v "${PWD}/../data:/data:ro" `
  -v "${PWD}/config:/config:ro" `
  --name mill-local-csv `
  qpointz/mill-service-samples:0.8.0
```

Keep this terminal running.

## Run the Java example

Open a second terminal in `04_JavaClient/` and run:

### Linux/macOS

```bash
./gradlew run
```

### Windows PowerShell

```powershell
.\gradlew.bat run
```

Expected output is similar to:

```text
Mill JDBC URL -> jdbc:mill:http://localhost:8080
Mill API path -> /services/jet

=== Cities sample ===
id | city
...

=== Bookings count ===
bookings_count
...
```

## Optional overrides

### Linux/macOS

```bash
MILL_JDBC_URL="jdbc:mill:http://localhost:8080" MILL_API_PATH="/services/jet" ./gradlew run
```

### Windows PowerShell

```powershell
$env:MILL_JDBC_URL="jdbc:mill:http://localhost:8080"
$env:MILL_API_PATH="/services/jet"
.\gradlew.bat run
```

## Data note

This example uses the `skymill` schema.
All Skymill data is fully fictional and synthetic, for demos/testing only.

Schema reference: https://docs.qpointz.io/latest/reference/skymill-schema/
