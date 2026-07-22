#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PROPERTIES_FILE="$PROJECT_DIR/server/server.properties"
OVERRIDES_FILE="$PROJECT_DIR/config/server-overrides.env"

if [[ ! -f "$PROPERTIES_FILE" ]]; then
  echo "Missing generated server.properties; install and launch the server first." >&2
  exit 1
fi

# shellcheck source=../config/server-overrides.env
source "$OVERRIDES_FILE"

set_property() {
  local key="$1"
  local value="$2"
  local temporary="$PROPERTIES_FILE.tmp"

  awk -v key="$key" -v value="$value" '
    BEGIN { found = 0 }
    index($0, key "=") == 1 { print key "=" value; found = 1; next }
    { print }
    END { if (!found) print key "=" value }
  ' "$PROPERTIES_FILE" >"$temporary"
  mv "$temporary" "$PROPERTIES_FILE"
}

set_property "spawn-monsters" "$SPAWN_MONSTERS"

echo "Applied server property overrides."
