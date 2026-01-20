#!/usr/bin/env bash
set -euo pipefail

socket_path="$(tmux -L sandbox_4 display-message -p '#{socket_path}')"
session_name="$(tmux -L sandbox_4 display-message -p '#S')"

echo "Socket: $socket_path"
echo "Session: $session_name"

tmux -L sandbox_4 list-windows -F "#{window_id} #{window_name}"

TMUX_SOCKET="$socket_path" /bin/bash "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/setup_sandbox_4_session.sh" "$session_name"

tmux -L sandbox_4 list-windows -F "#{window_id} #{window_name}"
