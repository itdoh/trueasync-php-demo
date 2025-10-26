#!/usr/bin/env bash
set -euo pipefail

CONTROL_SOCK="/tmp/unit/control.unit.sock"
APP_DIR="/opt/app"

if [ ! -S "$CONTROL_SOCK" ]; then
  echo "Socket de control no encontrado: $CONTROL_SOCK"
  exit 1
fi

curl -v -X PUT --data-binary @"$APP_DIR/unit/unit-config.json"       --unix-socket "$CONTROL_SOCK"       http://localhost/config
