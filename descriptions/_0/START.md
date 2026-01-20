tmux Navigation, Metadata, and Preview System — Summary & Plan

Context

Goal: Turn tmux into the primary “workspace manager” with:
	•	Visual sidebar-style navigation (like IDE tabs)
	•	Fast fuzzy-style session switching
	•	Custom per-session metadata (descriptions)
	•	Optional README.md preview per session

Environment assumptions:
	•	tmux 3.6a
	•	macOS
	•	iTerm2 (or similar terminal)
	•	fish shell

⸻

What Is Already Working

1) Sidebar Session Picker (Primary Navigation)

Bound to:

Prefix + b

Config used:

# Sidebar-style popup for switching sessions
unbind-key b
bind-key b display-popup -E -w 30% -h 100% -x 0 -y 0 "tmux choose-session"

Behavior:
	•	Opens a left-side popup
	•	Lists tmux sessions
	•	Arrow keys navigate
	•	Enter switches session
	•	Esc/q closes

⸻

2) Session Descriptions via Custom tmux Option

We use a tmux user option:

@desc

Set description for current session:

tmux set-option -s @desc "Trading / COT / models"

Set description for a specific session:

tmux set-option -t mysession -s @desc "Notes / research"

Read description:

tmux show-option -s @desc

This allows:
	•	Persistent metadata attached to tmux sessions
	•	External tools or agents to update session context

⸻

3) Displaying Descriptions in Sidebar

When using choose-tree (instead of choose-session), we fixed duplication by using #{tree_name}.

Correct format example:

bind-key b display-popup -E -w 30% -h 100% -x 0 -y 0 \
  "tmux choose-tree -s -w -F '#{tree_name} — #{?#{session_option:@desc},#{session_option:@desc},(no desc)}'"

Why:
	•	choose-tree already prints labels
	•	#{tree_name} avoids repeating names

⸻

What Was Attempted and Abandoned

fzf Inside tmux Popup

We attempted:
	•	fzf-based fuzzy session switching inside display-popup
	•	Passing client TTY to re-target the original tmux client

Problems:
	•	tmux popups spawn separate ephemeral clients
	•	switch-client affects the popup client, not the main client
	•	TTY expansion inside popups is unreliable

Conclusion:
	•	External fzf inside tmux popups is brittle
	•	tmux-native choosers (choose-session, choose-tree) are stable and preferred

⸻

Current Open Goal

Add a preview pane inside the popup (bottom/right area) that:
	•	Shows contents of README.md (if present)
	•	Uses session “root directory”
	•	Updates when selection changes

This is similar to fzf preview panels.

⸻

Known Constraints

tmux Has No True Session Root

Each session contains:
	•	Windows
	•	Panes
	•	Each pane has its own working directory

So “session root” must be defined manually or approximated.

⸻

Recommended Architecture For Preview Feature

Step 1 — Define Explicit Session Root Metadata

Use another tmux option:

@root

Set when creating or attaching to a project:

tmux set-option -s @root "/path/to/project"

This becomes the authoritative root path.

⸻

Step 2 — Preview Script

Create script:

~/.tmux/scripts/session_readme_preview.sh

Responsibilities:
	1.	Input: session name
	2.	Resolve root path:
	•	First try: tmux option @root
	•	Fallback: active pane path
	3.	If README.md exists:
	•	Display first N lines
	4.	Else:
	•	Show “no README.md” message

⸻

Step 3 — Use choose-tree With Preview

Use choose-tree (not choose-session) because it supports preview commands.

Target binding pattern:

bind-key b display-popup -E -w 90% -h 90% -x 0 -y 0 \
  "tmux choose-tree -s -w \
    -F '#{tree_name} — #{?#{session_option:@desc},#{session_option:@desc},(no desc)}' \
    -P 'bash ~/.tmux/scripts/session_readme_preview.sh #{session_name}'"

Note:
	•	Exact preview flag behavior may vary by tmux build
	•	Needs validation inside sandbox tmux

⸻

Final Desired UX

User presses:

Prefix + b

Result:

Left side:
	•	Session list
	•	Shows name + description

Right/bottom panel:
	•	README.md preview for selected session

Use cases:
	•	Quick workspace context recall
	•	IDE-like project browser
	•	Metadata-driven navigation

⸻

Cleanup Already Performed

Removed:
	•	Temporary fzf scripts
	•	Debug logs in /tmp
	•	Broken switch-client popup logic

System now relies on:
	•	tmux native choose-session / choose-tree
	•	tmux session metadata (@desc, future @root)

⸻

Next Actions For LLM Agent
	1.	Verify tmux version supports choose-tree preview (-P)
	2.	Implement session_readme_preview.sh
	3.	Implement @root logic
	4.	Validate popup layout + preview rendering
	5.	Tune popup dimensions
	6.	Ensure no duplication of labels

⸻

Important Notes
	•	Prefer tmux-native features over shell hacks
	•	Avoid nested tmux client switching
	•	Use tmux options (@desc, @root) for all metadata
	•	Keep tmux as the “workspace source of truth”

⸻

End of handoff document.
