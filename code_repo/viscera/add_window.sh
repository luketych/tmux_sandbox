#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$script_dir"

exec /bin/bash "$repo_root/scripts/add_sandbox_4_preset_window.sh" "$@"
