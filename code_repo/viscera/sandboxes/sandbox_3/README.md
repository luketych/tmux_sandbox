# Sandbox 3

## Purpose
Session chooser with fzf and a dual preview (metadata + README). Designed for keyboard-driven selection with richer context.

## How to Run
```bash
tmux -L sandbox_3 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_3/tmux.conf" new-session
```

Ensure the wrapper is installed (see the repo README) so picker hooks can run.

## What to Expect
- A shell window plus a picker window when invoked.
- fzf list with two-column preview: metadata and README.

## How to Use
- Press Prefix+b to open a `picker` window and launch fzf.
- Use arrows to select a session; Enter to switch.

## Notes
- The picker is launched with `send-keys` to avoid emoji path parsing issues.
