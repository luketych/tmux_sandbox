# TMUX Socket Context

## Why it happened
Running tmux commands outside an attached session defaults to the user’s main tmux server (`/private/tmp/tmux-<uid>/default`). Without `TMUX_SOCKET` or `-L <server>`, new windows were created in the wrong server and the expected session was not found.

## How to avoid it
- Always target the right server when outside tmux: `tmux -L <server> ...` or set `TMUX_SOCKET` from `tmux -L <server> display-message -p '#{socket_path}'`.
- Pass the session name explicitly to helper scripts when running from outside tmux.
- Prefer a single entry command that exports `TMUX_SOCKET` once, then reuse it for subsequent helper calls.
