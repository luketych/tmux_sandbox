#!/usr/bin/env bash
set -euo pipefail

session_name="${1:-}"

if [ -z "$session_name" ]; then
  session_name="$(tmux display-message -p '#S')"
fi

if [ -z "$session_name" ]; then
  exit 0
fi

title="$(tmux display-message -p -t "$session_name:" "#{pane_title}")"

case "$title" in
  "OC |"*|*"OC |"*)
    ;;
  *)
    exit 0
    ;;
esac

root_path="$(tmux show-option -t "$session_name" -qv @root)"

if [ -z "$root_path" ]; then
  exit 0
fi

meta_path="$root_path/.tmux.md"
new_line="OpenCode: $title"

if [ ! -f "$meta_path" ]; then
  printf "%s\n" "$new_line" > "$meta_path"
  exit 0
fi

tmp_path="$meta_path.tmp"

awk -v replacement="$new_line" '
  BEGIN { updated = 0 }
  /^OpenCode:/ { print replacement; updated = 1; next }
  { print }
  END { if (!updated) print replacement }
' "$meta_path" > "$tmp_path"

mv "$tmp_path" "$meta_path"
