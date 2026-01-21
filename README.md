# tmux_sandbox

## Overview
This project provides tmux-based sandbox configurations and helper scripts for launching structured tmux sessions with metadata, previews, and automation.

## Sandboxes
Each sandbox has its own README with run instructions and usage notes:

- `sandboxes/sandbox_1/README.md`
- `sandboxes/sandbox_2/README.md`
- `sandboxes/sandbox_3/README.md`
- `sandboxes/sandbox_4/README.md`

## Wrapper Setup
The sandboxes use a wrapper script to avoid emoji path parsing issues in tmux command strings. Install it once:

```bash
mkdir -p /Users/luketych/bin
ln -s "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/tmux_sandbox_runner" "/Users/luketych/bin/tmux_sandbox_runner"
```

## Sandbox Launcher
The `scripts/launch_sandbox_tui` launcher uses `fzf` to pick a sandbox and supports options:

```bash
./scripts/launch_sandbox_tui --root "/path" --session mysession --detached --verbose
```

To skip `fzf`, pass `--sandbox`:

```bash
./scripts/launch_sandbox_tui --sandbox sandbox_4 --root "/path" --session mysession --detached
```

When using the launcher, sandbox 4 disables the `after-new-session` hook during creation to avoid detached failures. To restore the hook afterward, add `--restore-hook`.
