#!/usr/bin/env bash

SANDBOX_DEFAULT_WINDOWS=(
  "opencode||auto"
  "files||auto"
  "tui||auto"
  "summary||auto"
)

SANDBOX_PRESET_WINDOWS=(
  "eza_tree||bash -lc 'eza --tree; exec $SHELL'"
)
