#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE_JAR="$PROJECT_DIR/mods/minecrafter-rules/build/libs/minecrafter-rules-0.1.0.jar"
SERVER_MODS_DIR="$PROJECT_DIR/server/mods"

if lsof -nP -iTCP:25565 -sTCP:LISTEN >/dev/null 2>&1; then
  echo "Stop the Minecraft server before installing the rules mod." >&2
  exit 1
fi

if [[ ! -f "$SOURCE_JAR" ]]; then
  echo "Rules mod has not been built. Run scripts/build-rules-mod.sh first." >&2
  exit 1
fi

find "$SERVER_MODS_DIR" -maxdepth 1 -type f -name 'minecrafter-rules-*.jar' -delete
install -m 0644 "$SOURCE_JAR" "$SERVER_MODS_DIR/$(basename "$SOURCE_JAR")"

echo "Installed server-side rules mod: $SERVER_MODS_DIR/$(basename "$SOURCE_JAR")"
