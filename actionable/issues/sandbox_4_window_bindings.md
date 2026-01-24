---
depenencies:
  "code_repo/viscera/sandboxes/sandbox_4/tmux.conf":
    context: "The hard bindings (`bind-key -n M-1..M-4`) live here; any change to default navigation starts with this file."
  "code_repo/viscera/scripts/setup_sandbox_4_session.sh window naming":
    context: "This script ensures window names like `opencode`, `files`, `tui`, and `summary`; if bindings change, confirm the setup still aligns with the intended navigation model."
dependents:
  "Preset window workflows":
    context: "Preset windows like `eza_tree` and `picker` rely on smooth navigation; fixing the hard binds avoids broken shortcuts when presets add or replace windows."
---
# Sandbox 4 Window Bindings

## Issue
 Sandbox 4 hard-binds Option/Alt shortcuts to window names in `code_repo/viscera/sandboxes/sandbox_4/tmux.conf`:

- `M-1` -> `opencode`
- `M-2` -> `files`
- `M-3` -> `tui`
- `M-4` -> `summary`

If a named window is killed (for example `summary`), the binding still targets that name. Pressing the shortcut fails and it can feel like window switching is broken, especially when new preset windows are added.

## Workarounds
- Recreate default windows with `./setup_session.sh "$(tmux display-message -p '#S')"`.
- Switch by name when using presets: `tmux select-window -t eza_tree` or `tmux select-window -t picker`.
- Use tmux built-ins (`Prefix + w`, `Prefix + n`, `Prefix + p`) instead of the hard binds.

## Option: Drop Hard Binds
 It is possible to remove the hard `bind-key -n M-1..M-4` lines from `code_repo/viscera/sandboxes/sandbox_4/tmux.conf`. That would:

- Avoid broken shortcuts when windows are removed or renamed.
- Let tmux manage navigation dynamically.
- Keep presets and ad-hoc windows from conflicting with fixed key assumptions.

Tradeoff: it removes fast muscle-memory jumps to the default window names. If we want to keep quick access, we could replace these with a chooser (like `choose-tree`) or a small window picker that lists current windows.
