# Sandbox 3 Report

## Notes
- fzf preview pane was blank when launched from tmux popup because fzf used fish for its preview shell, which choked on emoji paths and emitted `starship init fish` errors.
- Fixed by forcing fzf preview to run under bash in `scripts/session_picker_fzf.sh` (set `SHELL=/bin/bash` and wrap the preview command with `bash`).
