# Stabilize Launcher

## Goal
Make `launch_sandbox_tui` robust across interactive and detached sessions while improving diagnostics and safety.

## Proposed Improvements
- **Default hook restore:** Always restore the sandbox 4 hook unless `--no-restore-hook`.
- **Session collision handling:** If a session exists, prompt to attach, replace, or pick a new name.
- **Better root handling:** `--root auto` could resolve to the repo root via `git rev-parse --show-toplevel` or fallback.
- **Non-interactive mode:** `--sandbox` already exists; add `--no-fzf` or `--auto`.
- **Verbose diagnostics:** Implemented. `--verbose` now logs resolved root and tmux commands.
- **Safety:** Implemented. Launcher validates `--root` exists and warns when it is `/`.
