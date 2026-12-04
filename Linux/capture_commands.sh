#!/usr/bin/env bash
# Author: Krishav Raj — Roll No. 2601730210
# Capture the exact Linux command outputs required by the Zosima Q1 rubric.
set -euo pipefail
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
OUT="$ROOT_DIR/Linux/commands_output.txt"
{
  echo "===== ls -la ~ ====="
  ls -la "$HOME"
  echo
  echo "===== ps aux | head -10 ====="
  ps aux | head -10 || true
  echo
  echo "===== df -h ====="
  df -h
  echo
  echo "===== free -h ====="
  free -h
} > "$OUT"
printf 'Linux command outputs saved to %s\n' "$OUT"
