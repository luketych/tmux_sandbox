# Sandbox 4

## Purpose
Four-window workspace with live summary output. This sandbox focuses on a full session layout and continuous metadata visibility.

## How to Run
```bash
tmux -L sandbox_4 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/sandboxes/sandbox_4/tmux.conf" new-session
```

Ensure the wrapper is installed (see the repo README) so hooks can run.

## What to Expect
- Windows: `opencode`, `files`, `tui`, `summary`.
- `summary` shows session root, description, and README preview.

## How to Use
- Use Alt/Option+1..4 to switch windows.
- If the summary window is missing, run:
```bash
TMUX_SOCKET="$(tmux display-message -p '#{socket_path}')" \
  /bin/bash "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/setup_sandbox_4_session.sh" "$(tmux display-message -p '#S')"
```
