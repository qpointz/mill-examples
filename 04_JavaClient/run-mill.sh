#!/usr/bin/env bash
set -euo pipefail

docker run -ti --rm \
  -p "8080:8080" -p "9090:9090" \
  --name mill \
  qpointz/mill-service-samples:0.8.0
