# Stabilize Launcher

## Goal
Make `launch_sandbox_tui` robust across interactive and detached sessions while improving diagnostics and safety.

## Status
### Implemented
#### Verbose diagnostics
`--verbose` now logs resolved root and tmux commands so launches are easier to troubleshoot.

#### Safety
Launcher validates `--root` exists and warns when it is `/` to avoid accidental runs from the filesystem root.

### Proposed Improvements
#### Default hook restore
Always restore the sandbox 4 hook after launch unless a `--no-restore-hook` flag is passed. This keeps normal behavior for later sessions without reintroducing detached errors.

#### Session collision handling
If a session name already exists, prompt to attach, replace, or choose a new name so the launcher avoids silent failures.

#### Picker window reuse
When `Prefix + b` is pressed in sandbox 3, reuse an existing `picker` window or generate a unique picker name to avoid name collisions.

#### Better root handling
Add `--root auto` to resolve the repo root via `git rev-parse --show-toplevel`, with a fallback to the current directory.

#### Non-interactive mode
`--sandbox` already exists; consider `--no-fzf` or `--auto` to skip UI selection in scripts and CI.
