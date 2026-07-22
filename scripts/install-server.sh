#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVER_DIR="$PROJECT_DIR/server"
VERSIONS_FILE="$PROJECT_DIR/manifests/server.env"
JAVA_BIN="$SERVER_DIR/runtime/temurin-21.jdk/Contents/Home/bin/java"

# shellcheck source=../manifests/server.env
source "$VERSIONS_FILE"

if [[ ! -x "$JAVA_BIN" ]]; then
  echo "Missing project-local Java 21 runtime: $JAVA_BIN" >&2
  echo "Install Temurin 21 before running this script." >&2
  exit 1
fi

ACTUAL_JAVA_MAJOR="$($JAVA_BIN -version 2>&1 | sed -n 's/.*version "\([0-9][0-9]*\).*/\1/p' | head -n 1)"
if [[ "$ACTUAL_JAVA_MAJOR" != "$JAVA_MAJOR_VERSION" ]]; then
  echo "Expected Java $JAVA_MAJOR_VERSION but found Java $ACTUAL_JAVA_MAJOR." >&2
  exit 1
fi

INSTALLER_JAR="$SERVER_DIR/fabric-installer-$FABRIC_INSTALLER_VERSION.jar"
INSTALLER_URL="https://maven.fabricmc.net/net/fabricmc/fabric-installer/$FABRIC_INSTALLER_VERSION/fabric-installer-$FABRIC_INSTALLER_VERSION.jar"

mkdir -p "$SERVER_DIR"
if [[ ! -f "$INSTALLER_JAR" ]]; then
  curl --fail --location --output "$INSTALLER_JAR" "$INSTALLER_URL"
fi

ACTUAL_INSTALLER_SHA256="$(shasum -a 256 "$INSTALLER_JAR" | awk '{print $1}')"
if [[ "$ACTUAL_INSTALLER_SHA256" != "$FABRIC_INSTALLER_SHA256" ]]; then
  echo "Fabric installer checksum mismatch; refusing to execute it." >&2
  exit 1
fi

"$JAVA_BIN" -jar "$INSTALLER_JAR" server \
  -dir "$SERVER_DIR" \
  -mcversion "$MINECRAFT_VERSION" \
  -loader "$FABRIC_LOADER_VERSION" \
  -downloadMinecraft

if [[ -f "$SERVER_DIR/server.properties" ]]; then
  "$PROJECT_DIR/scripts/configure-server.sh"
fi

echo "Fabric server installed in $SERVER_DIR"
