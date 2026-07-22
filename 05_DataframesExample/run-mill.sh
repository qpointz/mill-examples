#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

docker run --rm \
  -p "8080:8080" -p "9090:9090" \
  -v "${SCRIPT_DIR}/../data:/data:ro" \
  -v "${SCRIPT_DIR}/config:/config:ro" \
  --name mill-dataframes \
  qpointz/mill-service-samples:0.8.0
