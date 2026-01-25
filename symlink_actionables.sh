#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
project_name="$(basename "$script_dir")"
target_root="$HOME/_/Dev/actionables_and_around_actionables/actionables"
target_path="$target_root/$project_name"

if [ ! -d "$target_path" ]; then
  echo "Missing actionables folder: $target_path" >&2
  exit 1
fi

if [ -e "$script_dir/actionable" ] && [ ! -L "$script_dir/actionable" ]; then
  echo "Refusing to overwrite non-symlink: $script_dir/actionable" >&2
  exit 1
fi

if [ -L "$script_dir/actionable" ]; then
  current_target="$(readlink "$script_dir/actionable")"
  if [ "$current_target" = "$target_path" ]; then
    echo "actionable already linked to $target_path"
    exit 0
  fi
  rm "$script_dir/actionable"
fi

ln -s "$target_path" "$script_dir/actionable"
echo "Linked actionable -> $target_path"
