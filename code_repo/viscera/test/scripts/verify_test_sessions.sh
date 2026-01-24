#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-4}"
case "$sandbox_id" in
  1|2)
    echo "Sandbox ${sandbox_id} tests are no longer supported. Use 3 or 4."
    exit 1
    ;;
esac
server_name="sandbox_${sandbox_id}"

tmux -L "$server_name" show-option -t test_session_one -qv @root
tmux -L "$server_name" show-option -t test_session_one -qv @desc
tmux -L "$server_name" show-option -t test_session_two -qv @root
tmux -L "$server_name" show-option -t test_session_two -qv @desc
