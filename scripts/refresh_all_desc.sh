#!/usr/bin/env bash
set -euo pipefail

sync_script="/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/sync_session_desc.sh"

while read -r session_name; do
  [ -n "$session_name" ] || continue
  /bin/bash "$sync_script" "$session_name" || true
  if [ "${TMUX_SANDBOX_OPENCODE:-0}" = "1" ]; then
    /bin/bash "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/sync_opencode_title.sh" "$session_name" || true
  fi
done < <(tmux list-sessions -F '#S')

exit 0
