#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVER_MODS_DIR="$PROJECT_DIR/server/mods"
CLIENT_MODS_DIR="$HOME/Library/Application Support/minecraft/mods"
MANIFEST="$PROJECT_DIR/manifests/cobblemon.env"

# shellcheck source=../manifests/cobblemon.env
source "$MANIFEST"

install_artifact() {
  local file="$1"
  local url="$2"
  local expected_sha512="$3"
  local download="$PROJECT_DIR/server/$file.download"
  local actual_sha512

  curl --fail --location --output "$download" "$url"
  actual_sha512="$(shasum -a 512 "$download" | awk '{print $1}')"
  if [[ "$actual_sha512" != "$expected_sha512" ]]; then
    echo "Checksum mismatch for $file; refusing to install it." >&2
    rm -f "$download"
    exit 1
  fi

  install -m 0644 "$download" "$SERVER_MODS_DIR/$file"
  install -m 0644 "$download" "$CLIENT_MODS_DIR/$file"
  rm -f "$download"
}

mkdir -p "$SERVER_MODS_DIR" "$CLIENT_MODS_DIR"

# Remove only older Minecrafter-managed versions of these two artifacts.
find "$SERVER_MODS_DIR" "$CLIENT_MODS_DIR" -maxdepth 1 -type f \
  \( -name 'Cobblemon-fabric-*.jar' -o -name 'fabric-api-*.jar' \) \
  ! -name "$COBBLEMON_FILE" ! -name "$FABRIC_API_FILE" -delete

install_artifact "$COBBLEMON_FILE" "$COBBLEMON_URL" "$COBBLEMON_SHA512"
install_artifact "$FABRIC_API_FILE" "$FABRIC_API_URL" "$FABRIC_API_SHA512"

echo "Installed Cobblemon $COBBLEMON_VERSION and Fabric API $FABRIC_API_VERSION"
echo "Server mods: $SERVER_MODS_DIR"
echo "Client mods: $CLIENT_MODS_DIR"
