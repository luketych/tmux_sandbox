# TMUX Window Lifecycle

## Why it happened
tmux windows close when the command they start exits. One-shot commands like `eza --tree` or a picker script complete quickly, so the window disappears after you switch away.

## How to avoid it
- Keep the shell alive after a one-shot command: `bash -lc '<command>; exec $SHELL'`.
- Alternatively, set `remain-on-exit on` for those windows so closed output stays visible.
- Decide upfront whether a preset window should be interactive or transient and bake that into the preset command.
