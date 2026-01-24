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
base_dir="$script_dir"

bash "$base_dir/setup_test_sessions.sh" "$sandbox_id"
bash "$base_dir/verify_test_sessions.sh" "$sandbox_id"
bash "$base_dir/cleanup_test_sessions.sh" "$sandbox_id"
