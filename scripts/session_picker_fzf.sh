#!/usr/bin/env bash
set -euo pipefail

preview_script="/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/session_dual_preview.sh"

sessions="$(tmux list-sessions -F '#{session_name}	#{?#{session_option:@desc},#{session_option:@desc},(no desc)}')"

if [ -z "$sessions" ]; then
  echo "No tmux sessions found"
  exit 0
fi

preview_cmd="bash \"$preview_script\" {1}"

selected="$(printf "%s\n" "$sessions" | SHELL=/bin/bash fzf --delimiter $'\t' --with-nth=1,2 --preview "$preview_cmd" --preview-window=down:50%:wrap)"

if [ -z "$selected" ]; then
  exit 0
fi

session_name="$(printf "%s" "$selected" | cut -f1)"

if [ -z "$session_name" ]; then
  exit 0
fi

if [ -n "${TMUX_CLIENT:-}" ]; then
  tmux switch-client -c "$TMUX_CLIENT" -t "$session_name"
else
  tmux switch-client -t "$session_name"
fi
