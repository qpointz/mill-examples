# Metadata over platform HTTP (mill-py)

Call the Mill **metadata REST API** (`/api/v1/metadata/...`) from Python using `qpointz-mill-py`.

This is **not** the same URL as the SQL/Jet path used in `mill.connect` (`…/services/jet`). Metadata is served on the **Spring HTTP origin** (port `8080` by default), together with other REST endpoints.

If needed:

```bash
cd 07_MetadataPlatform
```

Assume your current directory is `07_MetadataPlatform/`.

## Objective

1. Start the sample Mill service in Docker with its local Basic-auth profile.
2. Run `metadata_platform.py`. The script is split into **named functions** (`example_*`) — one block per workflow:
   - **Entities** — list schema / table / attribute catalog entities (`list_entities` with `kind=…`).
   - **Facets on a table** — merged facet rows via `get_entity_facets` before and after changes.
   - **Facet type** — register a small custom facet type (`register_facet_type`) applicable to **table** entities.
   - **Assign** — attach a facet payload to a table (`assign_facet`).
   - **Catalog** — list facet types (`list_facet_types`) after registration.
3. Optionally print a short **canonical export** preview (YAML/JSON) when `MILL_METADATA_SHOW_EXPORT=true`.

## Prerequisites

1. **Python 3.10+**
2. **`pip`**
3. **Docker** (running before you start Mill)

## Install Python package

```bash
pip install -r requirements.txt
```

Installs `qpointz-mill-py` from PyPI — same idea as the other numbered examples.

## Start Mill

### Linux / macOS

```bash
./run-mill.sh
```

### Windows PowerShell

```powershell
.\run-mill.bat
```

Or explicitly:

```bash
docker run -ti --rm \
  -p "8080:8080" -p "9090:9090" \
  -e "SPRING_PROFILES_ACTIVE=skymill,secure-minimal" \
  --name mill \
  qpointz/mill-service-samples:0.8.0
```

The bundled local-only credentials are `admin` / `admin`. Do not reuse them in
any shared or production environment.

Keep that terminal open.

## Run the example

In a second terminal, from `07_MetadataPlatform/`:

### Linux / macOS

```bash
MILL_HTTP_USER=admin MILL_HTTP_PASSWORD=admin python metadata_platform.py
```

### Windows PowerShell

```powershell
$env:MILL_HTTP_USER="admin"
$env:MILL_HTTP_PASSWORD="admin"
python metadata_platform.py
```

Pick a table automatically from `list_entities(kind="table")`, or set `MILL_TABLE_ENTITY_URN` to a full model table URN.

## Environment variables

| Variable | Default | Meaning |
|----------|---------|---------|
| `MILL_HTTP_ORIGIN` | `http://localhost:8080` | Mill **HTTP base URL** (no path suffix). |
| `MILL_HTTP_USER` / `MILL_HTTP_PASSWORD` | (empty) | **Basic** auth credentials. Required for facet writes; the bundled secure sample uses `admin` / `admin`. |
| `MILL_METADATA_SCOPE` | `global` | Scope key passed to **facet** read/assign (`assign_facet`, `get_entity_facets`). Use the value your deployment expects (short `global` vs full `urn:mill/metadata/scope:global`). |
| `MILL_TABLE_ENTITY_URN` | *(auto)* | If set, overrides table selection (e.g. `urn:mill/model/table:skymill.cities`). |
| `MILL_DEMO_FACET_SLUG` | *(random)* | Last segment of `urn:mill/metadata/facet-type:<slug>` for the demo facet type; set to re-run against the same slug. |
| `MILL_METADATA_SHOW_EXPORT` | *(off)* | If `true` / `1` / `yes`, append export preview (`export_metadata`). |
| `MILL_METADATA_EXPORT_FORMAT` | `yaml` | With show-export: `yaml` or `json`. |

### PowerShell examples

Facet flow only:

```powershell
$env:MILL_HTTP_ORIGIN="http://localhost:8080"
$env:MILL_HTTP_USER="admin"
$env:MILL_HTTP_PASSWORD="admin"
$env:MILL_METADATA_SCOPE="global"
$env:MILL_TABLE_ENTITY_URN="urn:mill/model/table:skymill.cities"
python metadata_platform.py
```

Include export snippet:

```powershell
$env:MILL_METADATA_SHOW_EXPORT="true"
$env:MILL_METADATA_EXPORT_FORMAT="yaml"
$env:MILL_HTTP_USER="admin"
$env:MILL_HTTP_PASSWORD="admin"
python metadata_platform.py
```

## Client 0.8.0 path compatibility

Metadata entity identifiers are full URNs containing `/`, but Tomcat rejects
percent-encoded path separators (`%2F`) before the request reaches the metadata
controller. This example converts entity URNs to Mill's slash-free `UrnSlug`
representation and facet-type URNs to their namespace-local path keys before
calling path-based `qpointz-mill-py` methods.

## Related APIs in mill-py

- **Client factory:** `mill.metadata.connect` → `MetadataClient`
- **Bulk helpers:** `mill.metadata.bulk` (import bundle, parse export JSON) — see the `qpointz-mill-py` README in the main Mill repo for full API surface.

## Data note

Skymill demo data is synthetic; metadata content depends on how the sample image seeds catalog entities and facets.
