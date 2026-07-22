# Mill Examples

This repository contains runnable examples for Mill.

The examples are organized around three onboarding questions:

1. How to run Mill
2. How to connect to Mill
3. How to use Mill APIs and workflows

## Project Docs

- `docs/design/` for design and scope documents
- `docs/workitems/` for backlog, milestones, and execution work items

## Current Plan

- Bootstrap one example per track (`run`, `connect`, `use`)
- Keep each example runnable with minimal prerequisites
- Add short docs for expected output and troubleshooting

## Examples

- Example #001 QuickStart: `01_QuickStart/README.md`  
  Run Mill in Docker and execute a first Python query against sample data.
- Example #002 Connect Existing CSV Data: `02_ConnectCSV/README.md`  
  Mount local CSV files into Docker, register them via Flow source config, and query from Python.
- Example #003 JDBC Backend (H2 Init Script): `03_JdbcBackend/README.md`  
  Run Mill JDBC backend with in-memory H2 initialized from `data/skymill/skymill.sql`, then query from Python.
- Example #004 Java JDBC Client: `04_JavaClient/README.md`  
  Connect a Gradle-based Java sample to Mill through the JDBC driver.
- Example #005 DataFrames: `05_DataframesExample/README.md`  
  pandas-style flows over Mill from Python.
- Example #006 Mixing Formats: `06_MixingFormats/README.md`  
  CSV, Parquet, and Excel together in one Flow-backed demo.
- Example #007 Metadata Platform HTTP: `07_MetadataPlatform/README.md`  
  Use `mill.metadata` (`qpointz-mill-py`) against the Spring HTTP origin: list scopes and preview canonical metadata export (YAML/JSON).

See `docs/workitems/WI-001-bootstrap-mill-examples.md` for the first delivery item.
