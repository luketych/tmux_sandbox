# Unified Test Runner

## Goal
Provide a single test runner script that invokes all test scripts with consistent flags so CI and local runs stay in sync as new tests are added.

## Proposed Script
- Location: `test/scripts/run_tests.sh` (or replace/extend `run_all_tests.sh`)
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
bash test/scripts/run_tests.sh
bash test/scripts/run_tests.sh --list
bash test/scripts/run_tests.sh --only sandbox_4_e2e --keep-sessions
```

## Notes
- Keep the test registry in one place to avoid CI drift.
- Allow future tests to register themselves with a simple name + script path.
