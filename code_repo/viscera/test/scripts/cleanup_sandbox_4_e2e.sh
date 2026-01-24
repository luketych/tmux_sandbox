#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sandbox_root="$(cd "$script_dir/../.." && pwd)"
server_name="sandbox_4"

rm -f "$sandbox_root/test/resources/sandbox_4_summary.txt"
rm -f "$sandbox_root/README.md"
rm -f "$sandbox_root/.tmux.md"

tmux -L "$server_name" kill-session -t sandbox4_e2e 2>/dev/null || true
