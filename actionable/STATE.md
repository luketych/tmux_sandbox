# Actionable State

## Current Focus
- Stabilize sandbox 3 and sandbox 4 launch flows, especially under emoji path constraints.
- Keep picker behavior reliable while avoiding tmux command parsing failures.

## Current State
- Sandbox configs live under `sandboxes/` with per-sandbox READMEs.
- Sandbox 3 chooser runs via a picker window launched with `send-keys` (popup flow was unreliable).
- Emoji paths remain a known risk for tmux command strings.
- A no-emoji symlink is used in several places to avoid parsing failures.

## Open Issues
- Ensure sandbox 3 picker consistently opens and shows sessions.
- Confirm sandbox 4 hook uses safe paths and reliably creates all four windows.
- Decide whether to adopt a wrapper-based root resolver to avoid emoji path parsing globally.

## Active Proposals
- `proposals/implement_yaml_layouts/index.md`
- `proposals/stabilize_launcher/index.md`
- `proposals/tmux_tools_evaluation/index.md`

## Next Steps
1) Decide on a root resolver strategy (symlink vs wrapper).
2) Normalize all sandbox configs and scripts to use the chosen safe path strategy.
3) Verify sandbox 3 picker with test sessions and document the final workflow.
4) Re-run sandbox 4 E2E tests and confirm the interactive workflow.
5) Commit and tag a stable baseline once the above holds.
