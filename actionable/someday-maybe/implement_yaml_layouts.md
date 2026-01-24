# Implement YAML Layouts

## Goal
Define window layouts declaratively and generate tmux sessions from configuration, rather than hardcoding window creation in scripts.

## What It Looks Like
- `code_repo/viscera/scripts/layouts/sandbox_4.yaml`
- Config structure:

```yaml
session: sandbox_4
root: .
windows:
  - name: opencode
    command: "opencode"
  - name: files
    cwd:
      mode: find
      match: "cards.🃏"
      depth: 6
    command: "eza --tree -L 3"
```

## How It Works
- The launcher reads YAML using `yq`.
- It resolves the session root and each window’s working directory.
- It creates windows with the resolved `cwd` and runs the declared commands.

## Command Format
- Start with a **single command string**.
- Add **list support** later (optional), so both formats can coexist.

## Why This Helps
- Reusable layouts across sandboxes.
- Window changes become YAML edits, not shell logic changes.
- Easier experimentation without touching core scripts.
