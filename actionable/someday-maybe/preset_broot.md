# Preset Window: broot

## Goal
Add a sandbox 4 preset that opens broot for directory navigation.

## Proposed Command
```bash
bash -lc 'broot; exec $SHELL'
```

## Notes
- Keep the shell open after exit so the window stays visible.
- Add to `SANDBOX_PRESET_WINDOWS` when ready.
