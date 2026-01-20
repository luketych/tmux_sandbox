#!/usr/bin/env bash
set -euo pipefail

root_path="/Users/luketych/_/Dev/Dev_Classic/tmux_sandbox_noemoji"
preview_script="$root_path/scripts/session_dual_preview.sh"

default_log="$root_path/.tmux_tmp/sandbox_3_picker.log"
log_file="${SESSION_PICKER_LOG:-$default_log}"
log() {
  mkdir -p "$(dirname "$log_file")"
  touch "$log_file"
  printf "%s\n" "$1" >> "$log_file"
}

log "picker: start"
log "picker: tmux_socket=${TMUX_SOCKET:-<none>}"

tmux_cmd=(tmux)
if [ -n "${TMUX_SOCKET:-}" ]; then
  tmux_cmd=(tmux -S "$TMUX_SOCKET")
elif [ -n "${TMUX_SERVER_NAME:-}" ]; then
  tmux_cmd=(tmux -L "$TMUX_SERVER_NAME")
fi

log "picker: tmux_cmd=${tmux_cmd[*]}"

sessions="$("${tmux_cmd[@]}" list-sessions -F '#{session_name}	#{?#{session_option:@desc},#{session_option:@desc},(no desc)}')"

log "picker: sessions_raw=$(printf "%s" "$sessions")"

if [ -z "$sessions" ]; then
  log "picker: no sessions found"
  echo "No tmux sessions found"
  exit 0
fi

fzf_bin="$(command -v fzf || true)"
if [ -z "$fzf_bin" ]; then
  for candidate in /opt/homebrew/bin/fzf /usr/local/bin/fzf /usr/bin/fzf; do
    if [ -x "$candidate" ]; then
      fzf_bin="$candidate"
      break
    fi
  done
fi

if [ -z "$fzf_bin" ]; then
  echo "fzf not found"
  exit 1
fi

preview_cmd="bash \"$preview_script\" {1}"

selected="$(printf "%s\n" "$sessions" | SHELL=/bin/bash "$fzf_bin" --delimiter $'\t' --with-nth=1,2 --preview "$preview_cmd" --preview-window=down:50%:wrap)"

if [ -z "$selected" ]; then
  exit 0
fi

session_name="$(printf "%s" "$selected" | cut -f1)"

if [ -z "$session_name" ]; then
  exit 0
fi

if [ -n "${TMUX_CLIENT:-}" ]; then
  tmux switch-client -c "$TMUX_CLIENT" -t "$session_name"
else
  tmux switch-client -t "$session_name"
fi
