#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y       build-essential ca-certificates curl git pkg-config       libssl-dev libpcre2-dev zlib1g-dev       php-cli php-dev php-json php-mbstring php-xml php-curl jq rsync

echo "✓ Dependencias instaladas."
