#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-1}"
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
base_dir="$(cd "$script_dir/.." && pwd)/resources"
server_name="sandbox_${sandbox_id}"

tmux -L "$server_name" kill-session -t test_session_one 2>/dev/null || true
tmux -L "$server_name" kill-session -t test_session_two 2>/dev/null || true

rm -rf "$base_dir/session_one" "$base_dir/session_two"
