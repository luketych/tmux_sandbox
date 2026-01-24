#!/usr/bin/env bash
set -euo pipefail

session_name="${1:-}"

tmux_cmd=(tmux)
if [ -n "${TMUX_SOCKET:-}" ]; then
  tmux_cmd=(tmux -S "$TMUX_SOCKET")
elif [ -n "${TMUX_SERVER_NAME:-}" ]; then
  tmux_cmd=(tmux -L "$TMUX_SERVER_NAME")
fi

if [ -z "$session_name" ]; then
  echo "No session name provided"
  exit 0
fi

target_session="${session_name}:"

root_path="$("${tmux_cmd[@]}" show-option -t "$target_session" -qv @root || true)"
desc="$("${tmux_cmd[@]}" show-option -t "$target_session" -qv @desc || true)"

if [ -z "$root_path" ]; then
  root_path="(unknown)"
fi

printf "Session: %s\n" "$session_name"
printf "Root: %s\n" "$root_path"

if [ -n "$desc" ]; then
  printf "Desc: %s\n" "$desc"
else
  printf "Desc: (no desc)\n"
fi

readme_path=""
if [ -n "$root_path" ] && [ "$root_path" != "(unknown)" ]; then
  for candidate in README.md README.MD Readme.md readme.md; do
    if [ -f "$root_path/$candidate" ]; then
      readme_path="$root_path/$candidate"
      break
    fi
  done
fi

if [ -n "$readme_path" ]; then
  printf "\nREADME preview: %s\n" "$readme_path"
  printf "%s\n" "----------------------------------------"
  sed -n '1,20p' "$readme_path"
else
  printf "\nREADME preview: (none found)\n"
fi
