#!/usr/bin/env bash
set -euo pipefail

session_name="${1:-}"

if [ -z "$session_name" ]; then
  exit 0
fi

tmux_cmd=(tmux)
if [ -n "${TMUX_SOCKET:-}" ]; then
  tmux_cmd=(tmux -S "$TMUX_SOCKET")
elif [ -n "${TMUX_SERVER_NAME:-}" ]; then
  tmux_cmd=(tmux -L "$TMUX_SERVER_NAME")
fi

target_session="${session_name}:"

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"
noemoji_root="/Users/luketych/_/Dev/Dev_Classic/tmux_sandbox_noemoji"
noemoji_viscera="$noemoji_root/code_repo/viscera"
if [ ! -d "$noemoji_viscera" ]; then
  noemoji_viscera="$noemoji_root/viscera"
fi

# Prefer a no-emoji symlink to avoid shell parsing issues.
if [ -d "$noemoji_viscera/scripts" ]; then
  script_dir="$noemoji_viscera/scripts"
fi

sandbox_root="$(cd "$script_dir/.." && pwd)"
config_path="$sandbox_root/sandboxes/sandbox_4/config.sh"

SANDBOX_DEFAULT_WINDOWS=()
SANDBOX_PRESET_WINDOWS=()
if [ -f "$config_path" ]; then
  # shellcheck source=/dev/null
  source "$config_path"
fi

if [ "${#SANDBOX_DEFAULT_WINDOWS[@]}" -eq 0 ]; then
  SANDBOX_DEFAULT_WINDOWS=(
    "opencode||auto"
    "files||auto"
    "tui||auto"
    "summary||auto"
  )
fi

root_path="$("${tmux_cmd[@]}" show-option -t "$session_name" -qv @root)"
if [ -z "$root_path" ]; then
  root_path="$("${tmux_cmd[@]}" display-message -p -t "$target_session" "#{pane_current_path}")"
fi
if [ -z "$root_path" ]; then
  root_path="$HOME"
fi

if [ -d "$noemoji_viscera" ]; then
  if [ "$root_path" = "$repo_root" ]; then
    root_path="$noemoji_viscera"
  fi
fi

first_window="$("${tmux_cmd[@]}" list-windows -t "$target_session" -F '#{window_id}' | head -n 1)"

opencode_cmd="opencode"
if ! command -v opencode >/dev/null 2>&1; then
  opencode_cmd="bash"
fi

opencode_window="$(${tmux_cmd[@]} list-windows -t "$target_session" -F '#{window_id} #{window_name}' | awk '$2 == "opencode" {print $1; exit}')"
if [ -n "$first_window" ] && [ -z "$opencode_window" ]; then
  "${tmux_cmd[@]}" rename-window -t "$first_window" opencode
fi

opencode_window="$(${tmux_cmd[@]} list-windows -t "$target_session" -F '#{window_id} #{window_name}' | awk '$2 == "opencode" {print $1; exit}')"
if [ -z "$opencode_window" ]; then
  opencode_window="$(${tmux_cmd[@]} new-window -d -t "$target_session" -n opencode -c "$root_path" "$opencode_cmd" -P -F '#{window_id}' 2>/dev/null || true)"
fi

if [ -n "$opencode_window" ]; then
  "${tmux_cmd[@]}" send-keys -t "$opencode_window" "cd \"$root_path\"; $opencode_cmd" C-m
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

resolve_auto_command() {
  local name="$1"
  local command="$2"

  if [ "$command" != "auto" ]; then
    echo "$command"
    return 0
  fi

  case "$name" in
    opencode)
      echo "$opencode_cmd"
      ;;
    files)
      echo "$file_nav_cmd"
      ;;
    tui)
      echo "bash -lc 'echo \"TODO: set TUI navigator command\"; exec $SHELL'"
      ;;
    summary)
      echo "/bin/bash \"$script_dir/session_summary_watch.sh\" '$session_name'"
      ;;
    *)
      echo "bash -lc 'exec $SHELL'"
      ;;
  esac
}

for entry in "${SANDBOX_DEFAULT_WINDOWS[@]}"; do
  name="${entry%%||*}"
  command="${entry#*||}"

  if [ -z "$name" ]; then
    continue
  fi

  if [ "$name" = "opencode" ]; then
    continue
  fi

  if [ -z "$command" ] || [ "$command" = "$entry" ]; then
    command="auto"
  fi

  resolved_command="$(resolve_auto_command "$name" "$command")"
  ensure_window "$name" "$resolved_command"
done

if [ -n "$first_window" ]; then
  "${tmux_cmd[@]}" select-window -t "$first_window"
fi
