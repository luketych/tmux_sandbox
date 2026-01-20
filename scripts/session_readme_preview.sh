#!/usr/bin/env bash
set -euo pipefail

session_name="${1:-}"

if [ -z "$session_name" ]; then
  echo "No session name provided"
  exit 0
fi

root_path="$(tmux show-option -t "$session_name" -qv @root)"

if [ -z "$root_path" ]; then
  root_path="$(tmux display-message -p -t "$session_name" "#{pane_current_path}")"
fi

if [ -z "$root_path" ]; then
  echo "No root path for session: $session_name"
  exit 0
fi

readme_path=""
for candidate in README.md README.MD Readme.md readme.md; do
  if [ -f "$root_path/$candidate" ]; then
    readme_path="$root_path/$candidate"
    break
  fi
done

if [ -n "$readme_path" ]; then
  echo "README preview: $readme_path"
  echo "----------------------------------------"
  sed -n '1,120p' "$readme_path"
else
  echo "No README.md in $root_path"
fi
