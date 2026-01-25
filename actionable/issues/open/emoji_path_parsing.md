---
depenencies:
  "Audit tmux command strings in sandbox 3 picker flow":
    context: "Search for tmux `new-window`/`run-shell` commands that embed repo paths under `classic_(🎻)`; likely starting points are `code_repo/viscera/sandboxes/sandbox_3/tmux.conf` and `code_repo/viscera/scripts/session_picker_fzf.sh`."
  "Reproduce failure with emoji paths":
    context: "Run the picker using the emoji-containing repo path to confirm the failing command path; capture the exact tmux invocation so the fix can target the right call site."
dependents:
  "Future popup or chooser commands":
    context: "New scripts that embed repo paths in quoted tmux command strings will continue to fail with emoji paths until this is resolved, so this fix unblocks those additions."
---


# Emoji Path Parsing in tmux Commands

## Issue
The repository path contains an emoji (`classic_(🎻)`), which causes failures in tmux when commands are passed as quoted strings (e.g., `new-window "command"`, `run-shell`, or popup commands). Some tmux execution paths and shells do not reliably handle non-ASCII characters, leading to commands silently failing or exiting early.

## Where It Showed Up
- Sandbox 3: launching the picker via `new-window "env ... /path/to/script"` failed.
- Popup attempts also failed or exited before logging, likely due to shell parsing in the command string.

## Decision
Use `send-keys` to inject the command into the new window instead of passing the command as a quoted string to tmux.

## Rationale
- Avoids tmux/shell parsing of emoji-containing paths.
- Works consistently across shells and tmux execution paths.
- Keeps the picker behavior intact without requiring path renames.

## Current Implementation
Sandbox 3 uses:
- `new-window` to create the picker window.
- `send-keys` to run the picker command.
