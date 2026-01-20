#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-1}"
base_dir="/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/test/resources"
config_path="/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/sandboxes/sandbox_${sandbox_id}/tmux.conf"
server_name="sandbox_${sandbox_id}"

tmux -L "$server_name" source-file "$config_path" 2>/dev/null || true

mkdir -p "$base_dir/session_one" "$base_dir/session_two"

echo "Session One description: alpha" > "$base_dir/session_one/.tmux.md"
echo "Session Two description: beta" > "$base_dir/session_two/.tmux.md"

tmux -L "$server_name" -f "$config_path" new-session -d -s test_session_one -c "$base_dir/session_one" || true
tmux -L "$server_name" set-option -t test_session_one @root "$base_dir/session_one" || true
TMUX_SERVER_NAME="$server_name" /Users/luketych/bin/tmux_sandbox_runner sync_session_desc test_session_one || true

tmux -L "$server_name" -f "$config_path" new-session -d -s test_session_two -c "$base_dir/session_two" || true
tmux -L "$server_name" set-option -t test_session_two @root "$base_dir/session_two" || true
TMUX_SERVER_NAME="$server_name" /Users/luketych/bin/tmux_sandbox_runner sync_session_desc test_session_two || true
