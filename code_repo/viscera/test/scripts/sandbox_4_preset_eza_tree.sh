#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sandbox_root="$(cd "$script_dir/../.." && pwd)"
server_name="sandbox_4"
session_name="sandbox4_preset_eza_tree"
root_dir="$sandbox_root"

cleanup() {
  tmux -L "$server_name" kill-session -t "$session_name" 2>/dev/null || true
}

trap cleanup EXIT

if ! tmux -L "$server_name" has-session 2>/dev/null; then
  tmux -L "$server_name" new-session -d -s "$session_name" -c "$root_dir"
else
  tmux -L "$server_name" new-session -d -s "$session_name" -c "$root_dir" 2>/dev/null || true
fi

tmux -L "$server_name" set-option -t "$session_name" @root "$root_dir"

TMUX_SOCKET="$(tmux -L "$server_name" display-message -p '#{socket_path}')" \
  /bin/bash "$sandbox_root/scripts/setup_sandbox_4_session.sh" "$session_name"

tmux -L "$server_name" new-window -d -t "$session_name" -n "eza_tree" -c "$root_dir" "eza --tree" >/dev/null 2>&1 || true

if ! tmux -L "$server_name" list-windows -t "$session_name" -F '#{window_name}' | grep -qx "eza_tree"; then
  echo "Missing preset window: eza_tree"
  exit 1
fi

echo "Sandbox 4 preset eza_tree test passed"
