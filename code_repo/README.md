# tmux_sandboxes

## Overview
This repo collects tmux sandbox configurations plus helper scripts for launching structured tmux sessions with metadata, previews, and automation.

Primary runtime assets live under `code_repo/viscera/`.

## Prerequisites
- tmux
- eza (used in preset tests)

Install the runner once so tmux hooks can call helpers:

```bash
bash code_repo/viscera/scripts/install_runner.sh
```

## Tests (High Level)
All runnable test scripts are under `code_repo/viscera/test/scripts/`.

Common entry points:
```bash
bash code_repo/viscera/test/scripts/sandbox_4_e2e.sh
bash code_repo/viscera/test/scripts/sandbox_4_preset_eza_tree.sh
bash code_repo/viscera/test/scripts/run_all_tests.sh 4
```

If you need cleanup after a failed run:
```bash
bash code_repo/viscera/test/scripts/cleanup_test_sessions.sh 4
```

## Sandbox 4 (How to Run)
```bash
tmux -L sandbox_4 -f "/Users/luketych/_/Dev/Dev_Classic/classic_(🎻)/_tools/tmux/tmux_sandboxes/code_repo/viscera/sandboxes/sandbox_4/tmux.conf" new-session
```

Helpful helpers:
```bash
./code_repo/viscera/setup_session.sh "$(tmux display-message -p '#S')"
./code_repo/viscera/add_window.sh eza_tree
```
