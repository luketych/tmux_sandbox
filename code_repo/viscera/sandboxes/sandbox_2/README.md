# Sandbox 2

## Purpose
Experimental sandbox for OpenCode title and postfix metadata updates. Builds on sandbox 1 by exploring how pane titles can update `.tmux.md`.

## How to Run
```bash
tmux -L sandbox_2 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_2/tmux.conf" new-session
```

## What to Expect
- A single shell window.
- Session description updates when OpenCode pane titles include the expected prefix.

## How to Use
- Press Prefix+b to open the chooser list with descriptions.
- OpenCode titles containing `OC |` should sync into `.tmux.md`.
