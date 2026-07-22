#!/usr/bin/env bash

set -euo pipefail

if [[ "$#" -ne 1 ]]; then
  echo "Usage: scripts/verify-backup.sh backups/minecrafter-TIMESTAMP.tar.gz" >&2
  exit 2
fi

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BACKUP_FILE="$1"
if [[ "$BACKUP_FILE" != /* ]]; then
  BACKUP_FILE="$PROJECT_DIR/$BACKUP_FILE"
fi

CHECKSUM_FILE="$BACKUP_FILE.sha256"
if [[ ! -f "$BACKUP_FILE" || ! -f "$CHECKSUM_FILE" ]]; then
  echo "Backup or checksum file is missing." >&2
  exit 1
fi

EXPECTED="$(awk '{print $1}' "$CHECKSUM_FILE")"
ACTUAL="$(shasum -a 256 "$BACKUP_FILE" | awk '{print $1}')"
if [[ "$ACTUAL" != "$EXPECTED" ]]; then
  echo "Backup checksum mismatch." >&2
  exit 1
fi

RESTORE_TEST_DIR="$(mktemp -d "${TMPDIR:-/tmp}/minecrafter-restore-test.XXXXXX")"
trap 'rm -rf "$RESTORE_TEST_DIR"' EXIT

tar -xzf "$BACKUP_FILE" -C "$RESTORE_TEST_DIR"
if [[ ! -f "$RESTORE_TEST_DIR/world/level.dat" ]]; then
  echo "Backup extracted but does not contain world/level.dat." >&2
  exit 1
fi

echo "Backup verified and restore-tested: $BACKUP_FILE"
