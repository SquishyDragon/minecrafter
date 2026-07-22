#!/usr/bin/env bash

set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
MOD_DIR="$PROJECT_DIR/mods/minecrafter-rules"
TOOLS_DIR="$PROJECT_DIR/server/build-tools"
GRADLE_VERSION=8.14.3
GRADLE_HOME="$TOOLS_DIR/gradle-$GRADLE_VERSION"
GRADLE_ZIP="$TOOLS_DIR/gradle-$GRADLE_VERSION-bin.zip"
JAVA_HOME="$PROJECT_DIR/server/runtime/temurin-21.jdk/Contents/Home"

if [[ ! -x "$JAVA_HOME/bin/java" ]]; then
  echo "Project-local Java 21 runtime is missing." >&2
  exit 1
fi

mkdir -p "$TOOLS_DIR"
if [[ ! -x "$GRADLE_HOME/bin/gradle" ]]; then
  curl --fail --location --output "$GRADLE_ZIP" \
    "https://services.gradle.org/distributions/gradle-$GRADLE_VERSION-bin.zip"
  unzip -q "$GRADLE_ZIP" -d "$TOOLS_DIR"
fi

JAVA_HOME="$JAVA_HOME" "$GRADLE_HOME/bin/gradle" -p "$MOD_DIR" clean build

echo "Built Minecrafter Rules mod in $MOD_DIR/build/libs"
