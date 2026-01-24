#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-4}"
case "$sandbox_id" in
  1|2)
    echo "Sandbox ${sandbox_id} tests are no longer supported. Use 3 or 4."
    exit 1
    ;;
esac
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
base_dir="$(cd "$script_dir/.." && pwd)/resources"
config_path="$(cd "$script_dir/../.." && pwd)/sandboxes/sandbox_${sandbox_id}/tmux.conf"
server_name="sandbox_${sandbox_id}"

tmux -L "$server_name" source-file "$config_path" 2>/dev/null || true

mkdir -p "$base_dir/session_one" "$base_dir/session_two"

echo "Session One description: alpha" > "$base_dir/session_one/.tmux.md"
echo "Session Two description: beta" > "$base_dir/session_two/.tmux.md"

tmux -L "$server_name" -f "$config_path" new-session -d -s test_session_one -c "$base_dir/session_one" || true
tmux -L "$server_name" set-option -t test_session_one @root "$base_dir/session_one" || true
TMUX_SERVER_NAME="$server_name" "$HOME/bin/tmux_sandbox_runner" sync_session_desc test_session_one || true

tmux -L "$server_name" -f "$config_path" new-session -d -s test_session_two -c "$base_dir/session_two" || true
tmux -L "$server_name" set-option -t test_session_two @root "$base_dir/session_two" || true
TMUX_SERVER_NAME="$server_name" "$HOME/bin/tmux_sandbox_runner" sync_session_desc test_session_two || true
