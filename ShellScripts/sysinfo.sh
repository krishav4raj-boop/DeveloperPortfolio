#!/usr/bin/env bash
# Author: Krishav Raj — Roll No. 2601730210
# Print a concise workstation report using standard Linux utilities.
set -euo pipefail

NAME="Krishav Raj"
ROLL="2601730210"
DATE_NOW="$(date '+%Y-%m-%d %H:%M:%S')"

if ! command -v lscpu >/dev/null 2>&1 || ! command -v free >/dev/null 2>&1; then
  echo "Error: lscpu and free are required (install util-linux and procps)." >&2
  exit 1
fi

CPU_MODEL="$(lscpu | awk -F: '/Model name/ {sub(/^[ \t]+/, "", $2); print $2; exit}')"
CORE_COUNT="$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/[ \t]/, "", $2); print $2; exit}')"
MEMORY="$(free -h | awk '/^Mem:/ {printf "Total: %s | Used: %s | Available: %s", $2, $3, $7}')"

echo "============================================================"
printf 'System Information Report — %s | Roll No. %s | %s\n' "$NAME" "$ROLL" "$DATE_NOW"
echo "============================================================"
printf 'CPU Model : %s\n' "${CPU_MODEL:-Unknown}"
printf 'CPU Cores : %s\n' "${CORE_COUNT:-Unknown}"
printf 'Memory    : %s\n' "${MEMORY:-Unavailable}"
echo
echo "Top 3 processes by CPU usage:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 4
echo
echo "Report generated successfully."
