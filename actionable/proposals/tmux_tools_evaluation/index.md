# Tmux Tooling Evaluation (tmuxp vs tmuxinator)

## Goal
Evaluate whether an external tmux session manager (tmuxp or tmuxinator) would simplify sandbox configuration and launching.

## Candidates
### tmuxp
- YAML/JSON session definitions (Python-based)
- Good for describing panes, windows, and commands in a structured way

### tmuxinator
- YAML session definitions (Ruby-based)
- Widely used for quick session setups, convention-driven

## Where They Fit
- Replace or complement our YAML layout idea for defining windows/commands
- Standardize how sessions are launched across sandboxes
- Provide a common entrypoint for multi-window setup

## What They Do Not Fix
- Emoji path parsing issues in tmux command strings
- TMUX_SOCKET isolation quirks across multiple tmux servers
- Our custom metadata flows (desc/README preview) still need scripts

## Pros
- Declarative session config (less custom scripting for layouts)
- Consistent, documented workflow for users
- Possible reuse of existing community patterns

## Cons
- Adds a new runtime dependency (Python or Ruby)
- Extra tooling to install and maintain
- Still need wrapper logic or safe paths for emoji handling
- Some of our custom hooks still require bespoke scripts

## Complexity Tradeoffs
### Complexity Reduced
- Less hand-written tmux window creation logic
- Clearer session layouts stored as config files

### Complexity Added
- Additional toolchain and version management
- New config format to learn and keep in sync
- Debugging across tool layers (tool + tmux + scripts)

## Recommendation
- Consider tmuxp if we move fully to YAML-driven layouts.
- Retain our custom scripts for metadata/preview logic regardless of tool choice.
- Treat this as optional: it improves layout management but does not solve emoji path issues.
