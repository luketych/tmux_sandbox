# Sandbox 1

## Purpose
Baseline sandbox for the session chooser and metadata sync. This is the simplest configuration and serves as the reference behavior for later sandboxes.

## How to Run
```bash
tmux -L sandbox_1 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_1/tmux.conf" new-session
```

## What to Expect
- A single shell window.
- Session metadata (`@root`, `@desc`) synced from `.tmux.md`.

## How to Use
- Press Prefix+b to open the chooser list (choose-tree) with descriptions.
- Update `.tmux.md` in a project root to change its description.
