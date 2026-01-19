# tmux_sandbox

## Overview
This project provides tmux-based sandbox configurations and helper scripts for launching structured tmux sessions with metadata, previews, and automation.

## Sandbox 3
Run sandbox 3 with the fzf picker and dual preview:

```bash
tmux -L sandbox_3 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/sandbox_tmux/sandbox_3/tmux.conf" new-session
```

## Sandbox 4 Notes
### Issue: Missing windows after `new-session`
When starting sandbox 4 with:

```bash
tmux -L sandbox_4 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/sandbox_tmux/sandbox_4/tmux.conf" new-session
```

The `after-new-session` hook uses `#{pane_current_path}` to set `@root`. If the tmux session starts in `/` (common in non-TTY or runner contexts), `@root` is set to `/` and the setup script cannot resolve the repo paths. The result is a session with a single window (often named `bash`) and no `opencode/files/tui/summary` windows.

### Workarounds
1) Start the session with a working directory and explicit name:
```bash
tmux -L sandbox_4 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/sandbox_tmux/sandbox_4/tmux.conf" \
  new-session -s sandbox4 -c "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox"
```

2) If the session already exists, set `@root` manually and run setup:
```bash
tmux -L sandbox_4 set-option -t sandbox4 @root "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox"
TMUX_SOCKET=/private/tmp/tmux-501/sandbox_4 \
  /bin/bash "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/setup_sandbox_4_session.sh" sandbox4
```

If you are already attached to the session, this one-liner works too:
```bash
TMUX_SOCKET="$(tmux display-message -p '#{socket_path}')" \
  /bin/bash "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox/scripts/setup_sandbox_4_session.sh" "$(tmux display-message -p '#S')"
```

3) Detached test flow (non-TTY):
```bash
tmux -L sandbox_4 new-session -d -s sandbox4_e2e -c "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_playground/tmux_sandbox"
```

### Notes on TMUX_SOCKET
Some scripts must target the correct tmux server using `TMUX_SOCKET`. The automated tests set it explicitly to avoid talking to the wrong server.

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
