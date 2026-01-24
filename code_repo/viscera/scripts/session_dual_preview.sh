#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"

session_name="${1:-}"

if [ -z "$session_name" ]; then
  echo "No session name provided"
  exit 0
fi

root_path="$(tmux show-option -t "$session_name" -qv @root)"
desc="$(tmux show-option -t "$session_name" -qv @desc)"

left_tmp="$(mktemp)"
right_tmp="$(mktemp)"
left_wrapped="$(mktemp)"
right_wrapped="$(mktemp)"

{
  echo "[Metadata]"
  echo "Session: $session_name"
  echo "Root: ${root_path:-unknown}"
  if [ -n "$desc" ]; then
    echo "Desc: $desc"
  else
    echo "Desc: (no desc)"
  fi
} > "$left_tmp"

{
  echo "[README]"
  "/bin/bash" "$repo_root/scripts/session_readme_preview.sh" "$session_name"
} > "$right_tmp"

sed 's/\t/    /g' "$left_tmp" | fold -s -w 60 > "$left_wrapped"
sed 's/\t/    /g' "$right_tmp" | fold -s -w 70 > "$right_wrapped"

paste -d $'\t' "$left_wrapped" "$right_wrapped" | awk -F $'\t' '{printf "%-60s | %s\n", $1, $2}'

rm -f "$left_tmp" "$right_tmp" "$left_wrapped" "$right_wrapped"
