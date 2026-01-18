#!/usr/bin/env bash
set -euo pipefail

sandbox_root="/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox"

bash "$sandbox_root/test/scripts/sandbox_4_e2e.sh"

if [ "${KEEP_SESSION:-0}" != "1" ]; then
  bash "$sandbox_root/test/scripts/cleanup_sandbox_4_e2e.sh"
fi

echo "Sandbox 4 detached run complete"
