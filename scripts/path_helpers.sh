#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sandbox_root="$(cd "$script_dir/.." && pwd)"

sandbox_root_path() {
  printf "%s" "$sandbox_root"
}

scripts_path() {
  printf "%s" "$script_dir"
}

sandbox_config_path() {
  local sandbox_id="${1:-1}"
  printf "%s" "$sandbox_root/sandbox_tmux/sandbox_${sandbox_id}/tmux.conf"
}

sandbox_test_scripts_path() {
  printf "%s" "$sandbox_root/test/scripts"
}

sandbox_test_resources_path() {
  printf "%s" "$sandbox_root/test/resources"
}
