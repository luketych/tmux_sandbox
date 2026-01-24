# Sandbox 3 Test Plan

## Goal
Validate the fzf-based chooser with dual preview (metadata + README) works in isolation.

## Setup
- Launch sandbox 3 in a dedicated tmux server:
  - `tmux -L sandbox_3 -f /Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_3/tmux.conf new-session`
- Create two test project roots under `test/resources/` with distinct `.tmux.md` and `README.md` files.

## Test Cases
1. **Chooser launches**
   - Press `prefix + b` and confirm the fzf list appears.
2. **Metadata preview**
   - Highlight each session and verify the left column shows session name, root, and description.
3. **README preview**
   - Highlight each session and verify the right column shows the README preview if present.
4. **No README behavior**
   - Remove a README from one test root and verify the preview reports missing README.
5. **Description refresh**
   - Update `.tmux.md`, exit chooser, re-open with `prefix + b`, and verify the description updates.

## Cleanup
- Kill the sandbox server:
  - `tmux -L sandbox_3 kill-server`
- Remove test resources created in `test/resources/`.

## Helper Scripts
- `test/scripts/setup_test_sessions.sh 3` to create test sessions.
- `test/scripts/verify_test_sessions.sh 3` to confirm `@root`/`@desc`.
- `test/scripts/cleanup_test_sessions.sh 3` to remove sessions and test data.
