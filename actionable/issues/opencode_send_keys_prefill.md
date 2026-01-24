---
depenencies:
  "code_repo/viscera/scripts/setup_sandbox_4_session.sh":
    context: "This helper injects `cd ...; opencode` via `send-keys`; update it to avoid sending keys into an already-running opencode UI."
  "Pane command detection":
    context: "Use `tmux display-message -p '#{pane_current_command}'` on the opencode window to confirm whether it is already running before sending keys."
dependents:
  "Sandbox 4 helper workflows":
    context: "Scripts like `code_repo/viscera/setup_session.sh` and `code_repo/viscera/scripts/debug_sandbox_4.sh` re-run the setup helper; they inherit the prefill issue until this fix is applied."
---
# Opencode Prefilled Command After Helpers

## Issue
After running helper scripts (for example `setup_session.sh` or `setup_sandbox_4_session.sh`), the opencode window sometimes shows a preloaded command in its input field (e.g. `cd ".../tmux_sandbox"; opencode`). The screenshot shows the command typed into opencode’s prompt even though opencode is already running.

## Likely Cause
`code_repo/viscera/scripts/setup_sandbox_4_session.sh` always sends `cd ...; opencode` to the opencode window via `send-keys`. When the helper is re-run while opencode is already running, those keystrokes get injected into the opencode UI instead of a shell prompt.

## Workarounds
- Avoid re-running the setup helper while opencode is already active.
- Run the helper before opening opencode, or restart the opencode window if it gets polluted.
- Clear the opencode input field manually and continue.

## Potential Fixes
- Only `send-keys` when the opencode window is newly created.
- Check the current pane command (`#{pane_current_command}`) and skip `send-keys` if it is already `opencode`.
- Add a `SKIP_OPENCODE_LAUNCH=1` env flag to suppress the `send-keys` injection when re-running setup.
