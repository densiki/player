#!/usr/bin/env bash
set -euo pipefail

SRC="${1:-.}"
DEST="$HOME/backup"
STAMP=$(date +%Y-%m-%d_%H-%M)

mkdir -p "$DEST"
tar -czf "$DEST/project_$STAMP.tar.gz" \
    --exclude=node_modules --exclude=.venv "$SRC"

echo "Backup created: $DEST/project_$STAMP.tar.gz"
