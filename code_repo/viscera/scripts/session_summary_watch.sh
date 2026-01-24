#!/usr/bin/env bash
set -uo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"

session_name="${1:-}"

if [ -z "$session_name" ]; then
  echo "No session name provided"
  exit 0
fi

interval="${SUMMARY_REFRESH_INTERVAL:-5}"

while true; do
  clear || true
  /bin/bash "$repo_root/scripts/session_summary.sh" "$session_name" || true
  sleep "$interval"
done
