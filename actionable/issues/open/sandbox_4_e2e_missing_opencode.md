---
depenencies:
  "code_repo/viscera/test/scripts/sandbox_4_e2e.sh session creation":
    context: "Creates the tmux session without loading the sandbox_4 tmux.conf, so default tmux options like automatic-rename apply during the test."
  "code_repo/viscera/scripts/setup_sandbox_4_session.sh window naming":
    context: "Renames the first window to opencode, which can be immediately overridden by tmux automatic-rename when the sandbox config is not loaded."
  "code_repo/viscera/sandboxes/sandbox_4/tmux.conf options":
    context: "Defines the intended sandbox behaviors; CI does not load this file when creating the E2E session, so defaults apply."
dependents:
  "CI job ci/tests Sandbox 4 E2E":
    context: "Fails with 'Missing window: opencode' when the opencode name is auto-renamed away by tmux defaults."
  "Future sandbox 4 window assertions":
    context: "Any tests that assert window names will be flaky until rename behavior is stabilized in the setup or test harness."
---
# Sandbox 4 E2E Missing opencode Window

## Summary
The CI job `61376544065` failed in the Sandbox 4 E2E step because the test could not find a tmux window named `opencode` and exited with code 1.

## Failure Location
- Script: `code_repo/viscera/test/scripts/sandbox_4_e2e.sh`
- Error: `Missing window: opencode`

## Root Cause
The test creates a tmux session without loading `code_repo/viscera/sandboxes/sandbox_4/tmux.conf`, so tmux defaults apply. With `automatic-rename` enabled, tmux renames the first window back to the running command (for example `bash`) right after `setup_sandbox_4_session.sh` renames it to `opencode`. The subsequent window check does not find `opencode` and fails.

## Proposed Fixes
### Option A: Test-only rename stabilization (least impact)
Add to `code_repo/viscera/test/scripts/sandbox_4_e2e.sh` before the window checks:

```bash
tmux -L "$server_name" set-option -t sandbox4_e2e automatic-rename off || true
tmux -L "$server_name" set-option -t sandbox4_e2e allow-rename off || true
```

Tradeoffs:
- Minimal impact, affects tests only.
- Leaves runtime behavior unchanged.
- Test harness diverges from real-world usage if the config is not loaded.

### Option B: Fix in setup script (broader, more correct)
Update `code_repo/viscera/scripts/setup_sandbox_4_session.sh` to disable auto-rename on the target session before renaming the first window.

Tradeoffs:
- Fixes CI and real usage when scripts are called directly.
- Changes runtime behavior by disabling auto-rename for sandbox 4 sessions.

### Option C: Load tmux.conf in the test
Create the session with the sandbox config:

```bash
tmux -L "$server_name" -f "$sandbox_root/sandboxes/sandbox_4/tmux.conf" new-session -d -s sandbox4_e2e -c "$root_dir"
```

Tradeoffs:
- Keeps test aligned with intended sandbox settings.
- Still leaves runtime scripts vulnerable if users do not load the config manually.

## Option B vs Option C (Compare/Contrast)
Option B (setup script change)
- Scope: affects all sandbox 4 sessions created via the setup helper.
- Behavior: disables auto-rename so window names remain stable.
- Risk: changes user-visible tmux behavior for sandbox 4 sessions.
- Alignment: fixes the root cause for CI and real usage.

Option C (load tmux.conf in the test)
- Scope: affects only the E2E test session.
- Behavior: uses the intended config for CI without changing runtime scripts.
- Risk: does not protect real-world runs that skip the config; CI may pass while manual runs still rename.
- Alignment: keeps CI aligned with the sandbox config but adds a hard dependency on the config path in tests.
