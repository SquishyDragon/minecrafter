#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$PROJECT_DIR"

bash -n scripts/*.sh
git diff --check

GENERATED_TRACKED="$(git ls-files server | grep -v '^server/README.md$' || true)"
if [[ -n "$GENERATED_TRACKED" ]]; then
  echo "Generated server files are tracked by Git:" >&2
  echo "$GENERATED_TRACKED" >&2
  exit 1
fi

# shellcheck source=../manifests/cobblemon.env
source manifests/cobblemon.env
# shellcheck source=../config/server-overrides.env
source config/server-overrides.env
# shellcheck source=../config/cobblemon-overrides.env
source config/cobblemon-overrides.env

verify_sha512() {
  local file="$1"
  local expected="$2"
  local actual

  if [[ ! -f "$file" ]]; then
    echo "Missing required artifact: $file" >&2
    exit 1
  fi
  actual="$(shasum -a 512 "$file" | awk '{print $1}')"
  if [[ "$actual" != "$expected" ]]; then
    echo "Checksum mismatch: $file" >&2
    exit 1
  fi
}

verify_sha512 "server/mods/$COBBLEMON_FILE" "$COBBLEMON_SHA512"
verify_sha512 "server/mods/$FABRIC_API_FILE" "$FABRIC_API_SHA512"

if ! diff -qr datapacks/minecrafter server/world/datapacks/minecrafter >/dev/null; then
  echo "Installed Minecrafter datapack differs from its source." >&2
  echo "Run scripts/install-datapacks.sh while the server is stopped." >&2
  exit 1
fi

if [[ ! -x server/runtime/temurin-21.jdk/Contents/Home/bin/java ]]; then
  echo "Project-local Java runtime is missing." >&2
  exit 1
fi

RULES_BUILD="mods/minecrafter-rules/build/libs/minecrafter-rules-0.1.0.jar"
RULES_INSTALLED="server/mods/minecrafter-rules-0.1.0.jar"
if [[ ! -f "$RULES_BUILD" || ! -f "$RULES_INSTALLED" ]] || ! cmp -s "$RULES_BUILD" "$RULES_INSTALLED"; then
  echo "Built and installed Minecrafter Rules mod artifacts differ or are missing." >&2
  echo "Run scripts/build-rules-mod.sh, stop the server, then run scripts/install-rules-mod.sh." >&2
  exit 1
fi

ACTUAL_SPAWN_MONSTERS="$(sed -n 's/^spawn-monsters=//p' server/server.properties)"
if [[ "$ACTUAL_SPAWN_MONSTERS" != "$SPAWN_MONSTERS" ]]; then
  echo "Generated server.properties differs from config/server-overrides.env." >&2
  echo "Run scripts/configure-server.sh while the server is stopped." >&2
  exit 1
fi

if [[ "$(jq -r '.exportStarterConfig' server/config/cobblemon/main.json)" != "$EXPORT_STARTER_CONFIG" ]] || \
   [[ "$(jq -r '.allowStarterOnJoin' server/config/cobblemon/starters.json)" != "$ALLOW_STARTER_ON_JOIN" ]] || \
   [[ "$(jq -r '.promptStarterOnceOnly' server/config/cobblemon/starters.json)" != "$PROMPT_STARTER_ONCE_ONLY" ]]; then
  echo "Generated Cobblemon config differs from config/cobblemon-overrides.env." >&2
  echo "Run scripts/configure-cobblemon.sh while the server is stopped." >&2
  exit 1
fi

echo "Project validation passed."
