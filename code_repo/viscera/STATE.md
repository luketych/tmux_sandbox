# tmux_sandbox Status

## Purpose
Build a tmux-based project metadata and session selector system with multiple sandboxes for experimentation.

## Current State

### Repo Layout
- `sandboxes/sandbox_1/tmux.conf`: baseline chooser + metadata sync.
- `sandboxes/sandbox_2/tmux.conf`: OpenCode postfix experiments.
- `sandboxes/sandbox_3/tmux.conf`: fzf chooser with dual preview (metadata + README).
- `sandboxes/sandbox_4/tmux.conf`: 4-window workspace (OpenCode, files, TUI, summary).
- `scripts/`: all shared tmux helper scripts.
- `test/`: test assets + plans.
  - `test/scripts/`: runnable test scripts.
  - `test/resources/`: temp test data.
  - `test/sandbox_3/TEST_PLAN.md`
  - `test/sandbox_4/TEST_PLAN.md`

### Key Scripts
- `scripts/sync_session_desc.sh`: sets `@desc` from first 150 chars of `.tmux.md`.
- `scripts/refresh_all_desc.sh`: refreshes all sessions; optional OpenCode sync.
- `scripts/sync_opencode_title.sh`: detects pane titles containing `OC |` and appends/updates `.tmux.md`.
- `scripts/session_readme_preview.sh`: prints README preview if present.
- `scripts/session_dual_preview.sh`: side-by-side metadata + README preview for fzf.
- `scripts/setup_sandbox_4_session.sh`: creates 4 windows and launches tools.
- `scripts/session_summary.sh`: summary output used by summary window.
- `scripts/session_summary_watch.sh`: refresh loop for summary window.
- `scripts/debug_sandbox_4.sh`: debug helper for window creation.
- `scripts/path_helpers.sh`: prints absolute paths to key folders.

### Sandbox 4 Behavior
- On `after-new-session`, `setup_sandbox_4_session.sh` runs.
- Windows: `opencode`, `files`, `tui`, `summary`.
- `Alt-1..4` switches between windows.
- `summary` shows `@root`, `@desc`, and README snippet.
- Some issues still under investigation: window creation errors in certain sessions with numeric names; improvements were made by using `session_name:` targeting and removing `set -e` in the summary watcher.
- Preset windows are configured in `sandboxes/sandbox_4/config.sh` and can be added with `add_window.sh`.

### Tests
- `test/scripts/sandbox_4_e2e.sh`: creates a test session, verifies window names, runs summary checks, asserts README/desc output.
- `test/scripts/cleanup_sandbox_4_e2e.sh`: cleanup for the E2E test.

## Known Issues / TODO
- Runner shell issue: the assistant’s command runner can’t spawn `/bin/zsh` (posix_spawn error), so tests were run locally.
- Sandbox 4 sometimes fails to create `summary` in existing sessions; fixed by using `session_name:` targets and removing `set -e` in `session_summary_watch.sh`.
- Some scripts still contain absolute paths; a path helper was added, but not yet wired into all scripts.
- If the summary window still disappears, add logging to `setup_sandbox_4_session.sh` and `session_summary_watch.sh`.
- tmux socket targeting and one-shot window commands can cause confusing behavior when running helpers outside tmux (see `actionable/lessons/`).

## Desired State
- Sandbox 4 reliably creates all windows (`opencode`, `files`, `tui`, `summary`) for any session name.
- OpenCode detection updates `.tmux.md` when pane title contains `OC |`.
- Sandbox 3 preview readable with clear separation and line wrapping.
- Test scripts should run cleanly via `test/scripts/` with optional sandbox ID.
- Replace hardcoded paths with `scripts/path_helpers.sh` to survive directory renames.

## How to Resume
1. Launch sandbox 4:
   - `tmux -L sandbox_4 -f /Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_4/tmux.conf new-session`
2. Run tests:
   - `bash test/scripts/sandbox_4_e2e.sh`
   - `bash test/scripts/cleanup_sandbox_4_e2e.sh`
3. Add preset windows:
   - `./add_window.sh eza_tree`
   - `./add_window.sh picker`
4. If summary missing:
   - `bash scripts/debug_sandbox_4.sh`
5. Use `scripts/path_helpers.sh` to reduce hardcoded paths.
