#!/usr/bin/env bash
set -euo pipefail

APP_DIR="/opt/app"
UNIT_DIR="/opt/unit"
STATE_DIR="/tmp/unit"
LOG_FILE="/tmp/unit/unit.log"
CONTROL_SOCK="$STATE_DIR/control.unit.sock"
MODULES_DIR="$UNIT_DIR/lib/unit/modules"

# Sincronizar app a /opt/app (excluye .git)
sudo mkdir -p "$APP_DIR"
rsync -a --delete --exclude ".git" ./ "$APP_DIR"

# Iniciar unitd
sudo "$UNIT_DIR/sbin/unitd"       --log "$LOG_FILE"       --state "$STATE_DIR"       --control "unix:$CONTROL_SOCK"       --modules "$MODULES_DIR"

# Esperar socket control
for i in {1..30}; do
  if [ -S "$CONTROL_SOCK" ]; then break; fi
  sleep 0.2
done

# Cargar configuración
curl -sS -X PUT --data-binary @"$APP_DIR/unit/unit-config.json"       --unix-socket "$CONTROL_SOCK"       http://localhost/config > /dev/null

echo "✓ Unit arrancado. Logs: $LOG_FILE"
