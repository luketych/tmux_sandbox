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
bash scripts/install_runner.sh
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

## Helpful Scripts
- `setup_session.sh`: recreate missing default windows for sandbox 4.
- `add_window.sh`: add a sandbox 4 preset window by name.
- `scripts/tmux_sandbox_runner`: wrapper for running helper actions from anywhere.

## Troubleshooting
- If commands run outside tmux target the wrong server, set `TMUX_SOCKET` explicitly (see `actionable/lessons/tmux_socket_context.md`).
- If a window disappears after you switch away, the command likely exited; use a preset with `exec $SHELL` or recreate the window (see `actionable/lessons/tmux_window_lifecycle.md`).

## Sandbox 4 Preset Demo (fish)
1) Create + attach, then add windows inside tmux

```fish
# one-time prerequisite
bash scripts/install_runner.sh
# make helpers runnable (safe to repeat)
chmod +x add_window.sh setup_session.sh scripts/add_sandbox_4_preset_window.sh
# fresh session
set server sandbox_4
set session sandbox4_demo
set root (pwd)
tmux -L $server kill-session -t $session 2>/dev/null
tmux -L $server new-session -d -s $session -c $root
tmux -L $server set-option -t $session @root $root
# setup defaults
set socket (tmux -L $server display-message -p '#{socket_path}')
env TMUX_SOCKET=$socket ./setup_session.sh $session
# attach
tmux -L $server attach -t $session
```

Now inside tmux, run:

```fish
./add_window.sh eza_tree
./add_window.sh picker
```

Switch to them:

```fish
tmux select-window -t eza_tree
tmux select-window -t picker
```

---

2) Create + attach, then add windows outside tmux

```fish
# one-time prerequisite
bash scripts/install_runner.sh
# make helpers runnable (safe to repeat)
chmod +x add_window.sh setup_session.sh scripts/add_sandbox_4_preset_window.sh
# fresh session
set server sandbox_4
set session sandbox4_demo
set root (pwd)
tmux -L $server kill-session -t $session 2>/dev/null
tmux -L $server new-session -d -s $session -c $root
tmux -L $server set-option -t $session @root $root
# setup defaults
set socket (tmux -L $server display-message -p '#{socket_path}')
env TMUX_SOCKET=$socket ./setup_session.sh $session
# add presets from outside tmux
env TMUX_SOCKET=$socket ./add_window.sh eza_tree $session
env TMUX_SOCKET=$socket ./add_window.sh picker $session
# attach
tmux -L $server attach -t $session
```

Switch to them (after attach):

```fish
tmux select-window -t eza_tree
tmux select-window -t picker
```
