#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-1}"
base_dir="/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/test/resources"
server_name="sandbox_${sandbox_id}"

tmux -L "$server_name" kill-session -t test_session_one 2>/dev/null || true
tmux -L "$server_name" kill-session -t test_session_two 2>/dev/null || true

rm -rf "$base_dir/session_one" "$base_dir/session_two"
