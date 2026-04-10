@echo off
setlocal

set "SCRIPT_DIR=%~dp0"

docker run --rm ^
  -p "8080:8080" -p "9090:9090" ^
  -v "%SCRIPT_DIR%..\data:/data:ro" ^
  -v "%SCRIPT_DIR%config:/config:ro" ^
  --name mill-dataframes ^
  qpointz/mill-service-samples:0.8.0
