#!/usr/bin/env bash
set -euo pipefail

PREFIX="/opt/unit"
SRC="/opt/unit-src"

sudo rm -rf "$SRC" && sudo mkdir -p "$SRC"
sudo rm -rf "$PREFIX" && sudo mkdir -p "$PREFIX"

if ! command -v git >/dev/null; then
  echo "git no está instalado. Ejecuta bin/install-deps.sh"
  exit 1
fi

sudo git clone https://github.com/nginx/unit.git "$SRC"
cd "$SRC"

sudo ./configure --prefix="$PREFIX"
sudo ./configure php
sudo make -j"$(nproc)"
sudo make install

sudo mkdir -p /tmp/unit
sudo mkdir -p /var/log/unit

echo "✓ NGINX Unit instalado en $PREFIX"
