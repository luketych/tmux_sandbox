#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-1}"
server_name="sandbox_${sandbox_id}"

tmux -L "$server_name" show-option -t test_session_one -qv @root
tmux -L "$server_name" show-option -t test_session_one -qv @desc
tmux -L "$server_name" show-option -t test_session_two -qv @root
tmux -L "$server_name" show-option -t test_session_two -qv @desc
