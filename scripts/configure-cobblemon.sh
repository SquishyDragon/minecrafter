#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MAIN_CONFIG="$PROJECT_DIR/server/config/cobblemon/main.json"
STARTER_CONFIG="$PROJECT_DIR/server/config/cobblemon/starters.json"
OVERRIDES_FILE="$PROJECT_DIR/config/cobblemon-overrides.env"

# shellcheck source=../config/cobblemon-overrides.env
source "$OVERRIDES_FILE"

json_boolean() {
  [[ "$1" == "true" ]] && printf 'true' || printf 'false'
}

update_json() {
  local file="$1"
  local filter="$2"
  local temporary="$file.tmp"
  jq "$filter" "$file" >"$temporary"
  mv "$temporary" "$file"
}

if [[ ! -f "$MAIN_CONFIG" ]]; then
  echo "Cobblemon main config has not been generated; launch the server once first." >&2
  exit 1
fi

update_json "$MAIN_CONFIG" ".exportStarterConfig = $(json_boolean "$EXPORT_STARTER_CONFIG")"

if [[ -f "$STARTER_CONFIG" ]]; then
  update_json "$STARTER_CONFIG" \
    ".allowStarterOnJoin = $(json_boolean "$ALLOW_STARTER_ON_JOIN") | .promptStarterOnceOnly = $(json_boolean "$PROMPT_STARTER_ONCE_ONLY")"
  echo "Applied Cobblemon main and starter configuration overrides."
else
  echo "Enabled starter-config export. Restart once to generate starters.json, then rerun this script."
fi
