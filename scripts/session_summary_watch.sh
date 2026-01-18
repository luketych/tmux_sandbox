#!/usr/bin/env bash
set -uo pipefail

session_name="${1:-}"

if [ -z "$session_name" ]; then
  echo "No session name provided"
  exit 0
fi

interval="${SUMMARY_REFRESH_INTERVAL:-5}"

while true; do
  clear || true
  /bin/bash "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/session_summary.sh" "$session_name" || true
  sleep "$interval"
done
