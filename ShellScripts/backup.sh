#!/usr/bin/env bash
# Author: Krishav Raj — Roll No. 2601730210
# Create a timestamped gzip-compressed tar archive of a source directory.
set -euo pipefail

if [[ $# -lt 1 ]]; then
  echo "Usage: ./backup.sh <folder>"
  exit 1
fi

SOURCE="$1"
if [[ ! -d "$SOURCE" ]]; then
  printf 'Error: folder does not exist: %s\n' "$SOURCE" >&2
  exit 1
fi

SOURCE_ABS="$(cd "$SOURCE" && pwd -P)"
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
TIMESTAMP="$(date '+%Y-%m-%d_%H-%M-%S')"
ARCHIVE="$BACKUP_DIR/backup_$TIMESTAMP.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

mkdir -p "$BACKUP_DIR"
if tar -czf "$ARCHIVE" -C "$(dirname "$SOURCE_ABS")" "$(basename "$SOURCE_ABS")"; then
  SIZE="$(du -h "$ARCHIVE" | awk '{print $1}')"
  printf 'Backup created successfully: %s (Size: %s)\n' "$ARCHIVE" "$SIZE"
  printf '%s | SUCCESS | %s | %s\n' "$TIMESTAMP" "$ARCHIVE" "$SIZE" >> "$LOG_FILE"
else
  printf '%s | FAILED | %s\n' "$TIMESTAMP" "$SOURCE_ABS" >> "$LOG_FILE"
  echo "Error: backup creation failed." >&2
  exit 1
fi
