#!/usr/bin/env bash
set -euo pipefail

URL=${1:-http://127.0.0.1:8080/}
THREADS=${2:-4}
CONN=${3:-100}
DUR=${4:-30s}

if ! command -v wrk >/dev/null; then
  echo "Instala wrk (sudo apt-get install -y wrk o compílalo desde https://github.com/wg/wrk)."
  exit 1
fi

echo "Benchmark: wrk -t$THREADS -c$CONN -d$DUR $URL"
wrk -t"$THREADS" -c"$CONN" -d"$DUR" "$URL"
