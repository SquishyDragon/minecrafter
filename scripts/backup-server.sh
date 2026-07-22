#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVER_DIR="$PROJECT_DIR/server"
BACKUP_DIR="$PROJECT_DIR/backups"
TIMESTAMP="$(date -u '+%Y%m%dT%H%M%SZ')"
BACKUP_FILE="$BACKUP_DIR/minecrafter-$TIMESTAMP.tar.gz"
TEMP_FILE="$BACKUP_FILE.partial"

if lsof -nP -iTCP:25565 -sTCP:LISTEN >/dev/null 2>&1; then
  echo "The Minecraft server is running on port 25565." >&2
  echo "Enter 'stop' in its console before creating an offline backup." >&2
  exit 1
fi

if [[ ! -f "$SERVER_DIR/world/level.dat" ]]; then
  echo "No initialized world found at $SERVER_DIR/world" >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"
trap 'rm -f "$TEMP_FILE"' EXIT

BACKUP_PATHS=(world)
for path in config server.properties whitelist.json ops.json banned-ips.json banned-players.json; do
  if [[ -e "$SERVER_DIR/$path" ]]; then
    BACKUP_PATHS+=("$path")
  fi
done

tar -czf "$TEMP_FILE" -C "$SERVER_DIR" "${BACKUP_PATHS[@]}"
tar -tzf "$TEMP_FILE" >/dev/null
mv "$TEMP_FILE" "$BACKUP_FILE"
shasum -a 256 "$BACKUP_FILE" >"$BACKUP_FILE.sha256"
trap - EXIT

echo "Created backup: $BACKUP_FILE"
echo "Checksum: $BACKUP_FILE.sha256"
