# tmux_sandbox

## Overview
This project provides tmux-based sandbox configurations and helper scripts for launching structured tmux sessions with metadata, previews, and automation.

## Sandboxes
Each sandbox has its own README with run instructions and usage notes:

- `sandboxes/sandbox_1/README.md`
- `sandboxes/sandbox_2/README.md`
- `sandboxes/sandbox_3/README.md`
- `sandboxes/sandbox_4/README.md`

## Sandbox Launcher
The `scripts/launch_sandbox_tui` launcher uses `fzf` to pick a sandbox and supports options:

```bash
./scripts/launch_sandbox_tui --root "/path" --session mysession --detached --verbose
```

To skip `fzf`, pass `--sandbox`:

```bash
./scripts/launch_sandbox_tui --sandbox sandbox_4 --root "/path" --session mysession --detached
```

By default, sandbox 4 disables the `after-new-session` hook for the launch to avoid detached failures. To restore the hook afterward, add `--restore-hook`.

When launching sandbox 4, it temporarily clears the `after-new-session` hook, creates the session, and restores the hook afterward. This prevents hook failures in detached mode while preserving default behavior for future sessions.
