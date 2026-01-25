#!/usr/bin/env bash

SANDBOX_DEFAULT_WINDOWS=(
  "opencode||auto"
  "files||auto"
  "tui||auto"
  "summary||auto"
)

SANDBOX_PRESET_WINDOWS=(
  "eza_tree||bash -lc 'eza --tree; exec $SHELL'"
  "picker||bash -lc '\"$PWD/scripts/tmux_sandbox_runner\" session_picker_fzf; exec $SHELL'"
)
