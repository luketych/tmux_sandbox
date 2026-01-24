# Sandbox 4 Test Plan

## Goal
Validate the 4-window workspace layout and auto-setup hook work reliably in a sandboxed tmux server.

## Setup
- Launch sandbox 4 in a dedicated tmux server:
  - `tmux -L sandbox_4 -f /Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_4/tmux.conf new-session`
- Ensure the workspace root has `.tmux.md` and optional `README.md`.

## Test Cases
1. **Window creation**
   - Confirm windows exist: `opencode`, `files`, `tui`, `summary`.
   - `tmux -L sandbox_4 list-windows -F "#{window_index} #{window_name}"`
2. **Window switching**
   - Use `Alt-1..4` to switch between windows.
3. **Summary content**
   - In `summary`, verify it shows session name, root, description, and README preview.
4. **OpenCode launch**
   - Confirm `opencode` starts, or falls back to `bash` if unavailable.
5. **File navigator**
   - In `files`, confirm it launches `ranger`/`nnn`/`lf` or falls back to `ls`.

## Cleanup
- Kill the sandbox server:
  - `tmux -L sandbox_4 kill-server`

## Helper Scripts
- `scripts/debug_sandbox_4.sh` to re-run setup and list windows.
- `scripts/setup_sandbox_4_session.sh` to rebuild windows for an existing session.
- `test/scripts/sandbox_4_e2e.sh` to validate window creation and switching.
- `test/scripts/cleanup_sandbox_4_e2e.sh` to remove the test session.
