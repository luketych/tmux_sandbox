#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"

socket_path="$(tmux -L sandbox_4 display-message -p '#{socket_path}')"
session_name="$(tmux -L sandbox_4 display-message -p '#S')"

echo "Socket: $socket_path"
echo "Session: $session_name"

tmux -L sandbox_4 list-windows -F "#{window_id} #{window_name}"

TMUX_SOCKET="$socket_path" /bin/bash "$repo_root/scripts/setup_sandbox_4_session.sh" "$session_name"

tmux -L sandbox_4 list-windows -F "#{window_id} #{window_name}"
