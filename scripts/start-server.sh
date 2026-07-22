#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SERVER_DIR="$PROJECT_DIR/server"
JAVA_BIN="$SERVER_DIR/runtime/temurin-21.jdk/Contents/Home/bin/java"

if [[ ! -x "$JAVA_BIN" || ! -f "$SERVER_DIR/fabric-server-launch.jar" ]]; then
  echo "Server is not installed. Run scripts/install-server.sh first." >&2
  exit 1
fi

cd "$SERVER_DIR"
exec "$JAVA_BIN" -Xms1G -Xmx4G -jar fabric-server-launch.jar nogui
