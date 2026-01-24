#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"
sync_script="$repo_root/scripts/sync_session_desc.sh"

while read -r session_name; do
  [ -n "$session_name" ] || continue
  /bin/bash "$sync_script" "$session_name" || true
  if [ "${TMUX_SANDBOX_OPENCODE:-0}" = "1" ]; then
    /bin/bash "$repo_root/scripts/sync_opencode_title.sh" "$session_name" || true
  fi
done < <(tmux list-sessions -F '#S')

exit 0
