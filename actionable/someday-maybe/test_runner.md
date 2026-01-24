# Unified Test Runner

## Goal
Provide a single test runner script that invokes all test scripts with consistent flags so CI and local runs stay in sync as new tests are added.

## Proposed Script
- Location: `code_repo/viscera/test/scripts/run_tests.sh` (or replace/extend `run_all_tests.sh`)
- Default: run every test in a curated list
- CI: call the runner once instead of listing tests inline

## Proposed Flags
- `--list`: print available tests
- `--only <name>`: run a named test (repeatable)
- `--skip <name>`: skip a named test (repeatable)
- `--keep-sessions`: preserve tmux sessions for debugging
- `--verbose`: echo commands before running

## Example Usage
```bash
bash code_repo/viscera/test/scripts/run_tests.sh
bash code_repo/viscera/test/scripts/run_tests.sh --list
bash code_repo/viscera/test/scripts/run_tests.sh --only sandbox_4_e2e --keep-sessions
```

## Notes
- Keep the test registry in one place to avoid CI drift.
- Allow future tests to register themselves with a simple name + script path.

## Sandbox Test Hygiene
"The better long-term fix is to make the tests self-cleaning and point all tmux calls at the sandbox server."

### Observations
- `code_repo/viscera/test/scripts/run_all_tests.sh` creates `.tmux.md` and `code_repo/viscera/test/resources/` but can exit before cleanup if a tmux command fails.
- `code_repo/viscera/scripts/sync_session_desc.sh` uses the default tmux server unless `TMUX_SOCKET` is set, which causes failures when the tests use `-L sandbox_*`.

### Recommended Fixes
- Update `code_repo/viscera/scripts/sync_session_desc.sh` to honor `TMUX_SERVER_NAME` (matching `code_repo/viscera/scripts/tmux_sandbox_runner`) so all calls target the correct server.
- Add a trap in `code_repo/viscera/test/scripts/run_all_tests.sh` (and/or setup/verify scripts) to always call cleanup even on failures.
- Decide whether to add `.tmux.md` and `code_repo/viscera/test/resources/` to `.gitignore` if these are expected local artifacts.
