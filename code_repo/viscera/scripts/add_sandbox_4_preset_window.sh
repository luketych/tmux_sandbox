#!/usr/bin/env bash
set -euo pipefail

preset_name="${1:-}"
session_name="${2:-}"

if [ -z "$preset_name" ]; then
  echo "Usage: $0 <preset_name> [session_name]"
  exit 1
fi

tmux_cmd=(tmux)
if [ -n "${TMUX_SOCKET:-}" ]; then
  tmux_cmd=(tmux -S "$TMUX_SOCKET")
elif [ -n "${TMUX_SERVER_NAME:-}" ]; then
  tmux_cmd=(tmux -L "$TMUX_SERVER_NAME")
fi

if [ -z "$session_name" ]; then
  session_name="$(${tmux_cmd[@]} display-message -p '#S' 2>/dev/null || true)"
fi

if [ -z "$session_name" ]; then
  echo "No session name provided"
  exit 1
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

SANDBOX_PRESET_WINDOWS=()
if [ -f "$config_path" ]; then
  # shellcheck source=/dev/null
  source "$config_path"
fi

if [ "${#SANDBOX_PRESET_WINDOWS[@]}" -eq 0 ]; then
  echo "No presets configured"
  exit 1
fi

preset_command=""
available_presets=()
for entry in "${SANDBOX_PRESET_WINDOWS[@]}"; do
  name="${entry%%||*}"
  command="${entry#*||}"

  if [ -n "$name" ]; then
    available_presets+=("$name")
  fi

  if [ "$name" = "$preset_name" ]; then
    preset_command="$command"
  fi
done

if [ -z "$preset_command" ] || [ "$preset_command" = "$preset_name" ]; then
  echo "Unknown preset: $preset_name"
  echo "Available presets: ${available_presets[*]:-none}"
  exit 1
fi

root_path="$(${tmux_cmd[@]} show-option -t "$session_name" -qv @root)"
if [ -z "$root_path" ]; then
  root_path="$(${tmux_cmd[@]} display-message -p -t "$target_session" "#{pane_current_path}")"
fi
if [ -z "$root_path" ]; then
  root_path="$PWD"
fi

if [ -d "$noemoji_viscera" ]; then
  if [ "$root_path" = "$repo_root" ]; then
    root_path="$noemoji_viscera"
  fi
fi

if "${tmux_cmd[@]}" list-windows -t "$target_session" -F '#{window_name}' | grep -qx "$preset_name"; then
  echo "Window already exists: $preset_name"
  exit 0
fi

if [ -z "$preset_command" ] || [ "$preset_command" = "auto" ]; then
  preset_command="bash -lc 'exec $SHELL'"
fi

"${tmux_cmd[@]}" new-window -d -t "$target_session" -n "$preset_name" -c "$root_path" "$preset_command" >/dev/null 2>&1 || true
echo "Added preset window: $preset_name"
