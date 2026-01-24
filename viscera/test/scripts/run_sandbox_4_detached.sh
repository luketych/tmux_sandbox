#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sandbox_root="$(cd "$script_dir/../.." && pwd)"

bash "$sandbox_root/test/scripts/sandbox_4_e2e.sh"

if [ "${KEEP_SESSION:-0}" != "1" ]; then
  bash "$sandbox_root/test/scripts/cleanup_sandbox_4_e2e.sh"
fi

echo "Sandbox 4 detached run complete"
