#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-1}"
base_dir="/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/test/scripts"

bash "$base_dir/setup_test_sessions.sh" "$sandbox_id"
bash "$base_dir/verify_test_sessions.sh" "$sandbox_id"
bash "$base_dir/cleanup_test_sessions.sh" "$sandbox_id"
