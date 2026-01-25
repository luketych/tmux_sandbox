#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
sandbox_root="$(cd "$script_dir/../.." && pwd)"
server_name="sandbox_4"
root_dir="$sandbox_root"
summary_log="$sandbox_root/test/resources/sandbox_4_summary.txt"

automation_desc="Sandbox 4 E2E description"

mkdir -p "$sandbox_root/test/resources"

cat > "$root_dir/.tmux.md" <<EOF
desc: $automation_desc
EOF

cat > "$root_dir/README.md" <<EOF
# Sandbox 4 Test README

This is a test README for sandbox 4 summary verification.
EOF

if ! tmux -L "$server_name" has-session 2>/dev/null; then
  tmux -L "$server_name" new-session -d -s sandbox4_e2e -c "$root_dir"
else
  tmux -L "$server_name" new-session -d -s sandbox4_e2e -c "$root_dir" 2>/dev/null || true
fi

# In CI there is no attached client, so tmux defaults can rename windows to the
# running command (e.g. "bash") and override the "opencode" rename.
# Disable auto-rename at both session and window scope to keep window names stable.
tmux -L "$server_name" set-option -t sandbox4_e2e -w automatic-rename off || true
tmux -L "$server_name" set-option -t sandbox4_e2e -w allow-rename off || true
# Apply the same rename controls to window index 0 explicitly (sandbox4_e2e:0).
tmux -L "$server_name" set-window-option -t sandbox4_e2e:0 automatic-rename off || true
tmux -L "$server_name" set-window-option -t sandbox4_e2e:0 allow-rename off || true

tmux -L "$server_name" set-option -t sandbox4_e2e @root "$root_dir"

TMUX_SERVER_NAME="$server_name" \
  /bin/bash "$sandbox_root/scripts/setup_sandbox_4_session.sh" sandbox4_e2e

TMUX_SERVER_NAME="$server_name" \
  /bin/bash "$sandbox_root/scripts/sync_session_desc.sh" sandbox4_e2e

expected_windows=(opencode files tui summary)
for name in "${expected_windows[@]}"; do
  if ! tmux -L "$server_name" list-windows -t sandbox4_e2e -F '#{window_name}' | grep -qx "$name"; then
    echo "Missing window: $name"
    exit 1
  fi
done

tmux -L "$server_name" select-window -t sandbox4_e2e:opencode
tmux -L "$server_name" select-window -t sandbox4_e2e:files
tmux -L "$server_name" select-window -t sandbox4_e2e:tui
tmux -L "$server_name" select-window -t sandbox4_e2e:summary

TMUX_SERVER_NAME="$server_name" \
  /bin/bash "$sandbox_root/scripts/session_summary.sh" sandbox4_e2e > "$summary_log"

if ! grep -q "Desc: desc: $automation_desc" "$summary_log"; then
  echo "Summary missing description"
  exit 1
fi

if ! grep -q "README preview: $root_dir/README.md" "$summary_log"; then
  echo "Summary missing README preview"
  exit 1
fi

echo "Sandbox 4 E2E test passed"
