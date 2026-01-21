#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd "$script_dir/.." && pwd)"

mkdir -p "$HOME/bin"
ln -sf "$repo_root/scripts/tmux_sandbox_runner" "$HOME/bin/tmux_sandbox_runner"

echo "Installed tmux_sandbox_runner to $HOME/bin/tmux_sandbox_runner"
