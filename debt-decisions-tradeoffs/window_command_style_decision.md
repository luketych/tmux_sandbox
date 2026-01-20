# Window Command Style Decision (Single String vs List)

## Context
We are defining how window launch commands are stored in sandbox layout configuration files. These configs describe which windows to create (opencode, files, tui, summary) and how each window should start up.

## Options Considered
### Option A: Single Command String
A single shell string for each window, e.g.:

```
command: "eza --tree -L 3"
```

### Option B: List of Commands
A list of steps for each window, e.g.:

```
command:
  - "cd docs"
  - "eza --tree -L 3"
```

## Decision
Start with **single command strings** and allow **lists later** without breaking existing configs. If we decide to support lists, both formats can coexist.

## Why Start With a Single String
- Easiest to author and read.
- Works well with complex shell logic (`;`, `&&`, pipes).
- No extra parsing rules are needed in the launcher.

## When It Makes Sense to Add Lists
Add list support when we need:
- Step-by-step control (stop on failure vs continue).
- Clear logging for each step.
- Conditional steps or reusable sequences.
- Safer quoting and fewer nested escapes.
- Programmatic edits (inserting or reordering steps).

## Migration Plan (If Needed)
- Keep `command` as a string.
- Also allow `command` to be a list.
- If list is provided, join with `;` (or configurable joiner).

## Notes
This decision is scoped to sandbox window launch commands and can be revisited as the launcher grows.
