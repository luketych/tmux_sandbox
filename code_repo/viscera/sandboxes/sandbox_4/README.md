# Sandbox 4

## Purpose
Four-window workspace with live summary output. This sandbox focuses on a full session layout and continuous metadata visibility.

## How to Run
```bash
tmux -L sandbox_4 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_4/tmux.conf" new-session
```

Ensure the wrapper is installed (see the repo README) so hooks can run.

## What to Expect
- Windows: `opencode`, `files`, `tui`, `summary`.
- `summary` shows session root, description, and README preview.

## How to Use
- Use Alt/Option+1..4 to switch windows.
- Run helper scripts from the repo root.
- If the summary window is missing, run:
```bash
./setup_session.sh "$(tmux display-message -p '#S')"
```

## Preset Windows
Preset windows are defined in `code_repo/viscera/sandboxes/sandbox_4/config.sh` and are not auto-created. To add one:

```bash
./add_window.sh eza_tree
```
