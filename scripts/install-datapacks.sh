#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_DIR="$PROJECT_DIR/datapacks/minecrafter"
TARGET_DIR="$PROJECT_DIR/server/world/datapacks/minecrafter"

if [[ ! -f "$PROJECT_DIR/server/world/level.dat" ]]; then
  echo "The server world has not been initialized." >&2
  exit 1
fi

mkdir -p "$TARGET_DIR"
rsync -a --delete "$SOURCE_DIR/" "$TARGET_DIR/"

echo "Installed Minecrafter datapack: $TARGET_DIR"
