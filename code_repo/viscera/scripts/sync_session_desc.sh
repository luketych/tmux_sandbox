#!/usr/bin/env bash
set -euo pipefail

tmux_cmd=(tmux)
if [ -n "${TMUX_SOCKET:-}" ]; then
  tmux_cmd=(tmux -S "$TMUX_SOCKET")
elif [ -n "${TMUX_SERVER_NAME:-}" ]; then
  tmux_cmd=(tmux -L "$TMUX_SERVER_NAME")
fi

session_name="${1:-}"

if [ -z "$session_name" ]; then
  session_name="$("${tmux_cmd[@]}" display-message -p '#S')"
fi

if [ -z "$session_name" ]; then
  exit 0
fi

root_path="$("${tmux_cmd[@]}" show-option -t "$session_name" -qv @root)"

if [ -z "$root_path" ]; then
  exit 0
fi

meta_path="$root_path/.tmux.md"

desc=""
if [ -f "$meta_path" ]; then
  desc="$(head -c 150 "$meta_path" | tr '\n' ' ' | tr '\r' ' ' | sed 's/[[:space:]]\{1,\}/ /g' | sed 's/^ *//;s/ *$//')"
fi

"${tmux_cmd[@]}" set-option -t "$session_name" @desc "$desc"
