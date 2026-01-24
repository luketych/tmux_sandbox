---
depenencies:
  "code_repo/viscera/scripts/sync_session_desc.sh":
    context: "This script ignores `TMUX_SERVER_NAME` and hits the default server; update it so tests using `-L sandbox_*` target the correct tmux server."
  "code_repo/viscera/test/scripts/run_all_tests.sh cleanup":
    context: "Add a trap here (or in related setup/verify scripts) to always call `cleanup_test_sessions.sh`, preventing leftover `test/resources/` data when a tmux command fails."
  "actionable/someday-maybe/test_runner.md":
    context: "The test-runner note already captures the hygiene plan; align any implementation with that roadmap so CI and local usage stay consistent."
dependents:
  "CI workflow in .github/workflows/ci.yml":
    context: "CI calls `code_repo/viscera/test/scripts/run_all_tests.sh`; fixing the server targeting prevents failures when the default tmux server is not running."
---
# Test Runner Uses Default tmux Server

## Summary
`code_repo/viscera/test/scripts/run_all_tests.sh` fails when `code_repo/viscera/scripts/sync_session_desc.sh` targets the default tmux server instead of the sandbox server used by the tests.

## Symptoms
- `bash code_repo/viscera/test/scripts/run_all_tests.sh 4` prints `no server running on /private/tmp/tmux-501/default`.
- `code_repo/viscera/test/resources/` is created but cleanup does not run because the script exits early.

## Root Cause
- `code_repo/viscera/scripts/sync_session_desc.sh` only honors `TMUX_SOCKET` and otherwise runs `tmux` against the default server.
- The tests use `tmux -L sandbox_4`, so the default server is not running.

## Suggested Fixes
- Update `code_repo/viscera/scripts/sync_session_desc.sh` to honor `TMUX_SERVER_NAME` (matching `code_repo/viscera/scripts/tmux_sandbox_runner`).
- Add a cleanup trap in `code_repo/viscera/test/scripts/run_all_tests.sh` (or in setup/verify scripts) to always run `cleanup_test_sessions.sh` on exit.
- Decide whether `.tmux.md` and `code_repo/viscera/test/resources/` should be ignored via `.gitignore` if they are expected local artifacts.

## Notes
- Related context captured in `actionable/someday-maybe/test_runner.md` under “Sandbox Test Hygiene”.
