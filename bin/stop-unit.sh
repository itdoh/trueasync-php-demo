#!/usr/bin/env bash
set -euo pipefail

if pgrep -x unitd >/dev/null; then
  sudo pkill -TERM unitd
  echo "✓ Unit detenido."
else
  echo "Unit no está corriendo."
fi
