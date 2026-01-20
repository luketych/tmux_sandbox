#!/usr/bin/env bash
set -uo pipefail

session_name="${1:-}"

if [ -z "$session_name" ]; then
  exit 0
fi

tmux_cmd=(tmux)
if [ -n "${TMUX_SOCKET:-}" ]; then
  tmux_cmd=(tmux -S "$TMUX_SOCKET")
fi

target_session="${session_name}:"

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Prefer a no-emoji symlink to avoid shell parsing issues.
if [ -d "/Users/luketych/_/Dev/Dev_Classic/tmux_sandbox_noemoji" ]; then
  script_dir="/Users/luketych/_/Dev/Dev_Classic/tmux_sandbox_noemoji/scripts"
fi

root_path="$("${tmux_cmd[@]}" show-option -t "$session_name" -qv @root)"
if [ -z "$root_path" ]; then
  root_path="$("${tmux_cmd[@]}" display-message -p -t "$target_session" "#{pane_current_path}")"
fi
if [ -z "$root_path" ]; then
  root_path="$HOME"
fi

if [ -d "/Users/luketych/_/Dev/Dev_Classic/tmux_sandbox_noemoji" ]; then
  if [ "$root_path" = "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox" ]; then
    root_path="/Users/luketych/_/Dev/Dev_Classic/tmux_sandbox_noemoji"
  fi
fi

first_window="$("${tmux_cmd[@]}" list-windows -t "$target_session" -F '#{window_id}' | head -n 1)"
if [ -n "$first_window" ]; then
  "${tmux_cmd[@]}" rename-window -t "$first_window" opencode
fi

opencode_cmd="opencode"
if ! command -v opencode >/dev/null 2>&1; then
  opencode_cmd="bash"
fi

if [ -n "$first_window" ]; then
  "${tmux_cmd[@]}" send-keys -t "$first_window" "cd \"$root_path\"; $opencode_cmd" C-m
fi

ensure_window() {
  local name="$1"
  local command="$2"

  if "${tmux_cmd[@]}" list-windows -t "$target_session" -F '#{window_name}' | grep -qx "$name"; then
    return 0
  fi

  "${tmux_cmd[@]}" new-window -d -t "$target_session" -n "$name" -c "$root_path" "$command" >/dev/null 2>&1 || true
}

file_nav_cmd="bash -lc 'ls; exec $SHELL'"
if command -v ranger >/dev/null 2>&1; then
  file_nav_cmd="ranger"
elif command -v nnn >/dev/null 2>&1; then
  file_nav_cmd="nnn"
elif command -v lf >/dev/null 2>&1; then
  file_nav_cmd="lf"
fi

ensure_window "files" "$file_nav_cmd"
ensure_window "tui" "bash -lc 'echo "\""TODO: set TUI navigator command"\""; exec $SHELL'"
ensure_window "summary" "/bin/bash \"$script_dir/session_summary_watch.sh\" '$session_name'"

if [ -n "$first_window" ]; then
  "${tmux_cmd[@]}" select-window -t "$first_window"
fi
