#!/usr/bin/env bash
set -euo pipefail

sandbox_id="${1:-1}"
script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
base_dir="$script_dir"

bash "$base_dir/setup_test_sessions.sh" "$sandbox_id"
bash "$base_dir/verify_test_sessions.sh" "$sandbox_id"
bash "$base_dir/cleanup_test_sessions.sh" "$sandbox_id"
