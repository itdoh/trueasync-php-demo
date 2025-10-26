#!/usr/bin/env bash
set -euo pipefail

echo "# GET /"
curl -s http://127.0.0.1:8080/ | jq .

echo -e "\n# GET /stream"
curl -s http://127.0.0.1:8080/stream

echo -e "\n# GET /slow?ms=800"
time curl -s http://127.0.0.1:8080/slow?ms=800 | jq .
