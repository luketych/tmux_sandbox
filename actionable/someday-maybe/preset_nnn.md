# Preset Window: nnn

## Goal
Add a sandbox 4 preset that opens the nnn file manager.

## Proposed Command
```bash
bash -lc 'nnn; exec $SHELL'
```

## Notes
- Keep the shell open after exit so the window stays visible.
- Add to `SANDBOX_PRESET_WINDOWS` when ready.
