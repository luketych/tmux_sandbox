
# tmux Session Metadata & Project Selector System

## Purpose

This document describes the design, intent, and implementation of a custom tmux-based **project metadata and session selection system**.

The system allows:

- Each tmux session to have persistent, human-readable metadata
- Metadata to live in the project filesystem (not tmux internals)
- Automatic syncing into tmux session options
- Display of descriptions directly inside the session selector UI
- External tools and LLM agents to read/write metadata safely

This turns tmux sessions into **self-describing project workspaces** rather than anonymous terminal instances.

---

# Table of Contents

1. System Goals & Philosophy  
2. High-Level Architecture  
3. Data Model (.tmux.md)  
4. tmux Runtime Metadata (@desc, @root)  
5. Sync Mechanism (Filesystem → tmux)  
6. Session Creation Flow  
7. Session Switching Flow  
8. UI Layer (Session Selector / Sidebar)  
9. Why choose-tree is required (and choose-session is insufficient)  
10. Hook Design & Constraints  
11. Manual Maintenance Commands  
12. Common Failure Modes  
13. Debugging Checklist  
14. Extension Ideas  

---

# 1. System Goals & Philosophy

## Problem Being Solved

Default tmux sessions are:

- Hard to identify  
- Non-semantic (random names or numbers)  
- Not discoverable  
- Not project-aware  

## Desired Behavior

Each tmux session should behave like a **project workspace**:

- Have a description  
- Be selectable with context  
- Be understandable without attaching  
- Be compatible with automation and AI agents  

## Design Principles

- Filesystem is source of truth  
- tmux is runtime cache only  
- Metadata must be human-editable  
- Metadata must be tool-editable  
- No fragile hacks (session renaming abuse, env var tricks)  

---

# 2. High-Level Architecture

Project Folder  
└── .tmux.md  
&nbsp;&nbsp;&nbsp;&nbsp;↓  
sync_session_desc.sh  
&nbsp;&nbsp;&nbsp;&nbsp;↓  
tmux session option (@desc)  
&nbsp;&nbsp;&nbsp;&nbsp;↓  
choose-tree UI  

### Components

Filesystem — Canonical metadata storage  
Shell Script — Sync + parsing logic  
tmux Options — Runtime metadata cache  
tmux UI — Display + selection  

---

# 3. Data Model (.tmux.md)

Each project root may contain a hidden file:

.tmux.md  

### Required Format

Only one field is currently required:

desc: <human readable description>

### Example

desc: University biomechanics research workspace

### Design Notes

- Simple key-value format  
- Easy for humans and agents to edit  
- Git-friendly  
- Extensible later  

---

# 4. tmux Runtime Metadata

Two session-scoped tmux options are used:

## @root

Stores the canonical project directory for the session.

Example:

@root = /Users/luke/_/University  

Used to:

- Locate .tmux.md  
- Anchor project identity  

## @desc

Stores the cached description.

Example:

@desc = University biomechanics research workspace  

Used to:

- Display metadata in tmux UI  
- Avoid filesystem reads during UI rendering  

---

# 5. Sync Mechanism

Script: sync_session_desc.sh

Purpose:

- Read .tmux.md  
- Extract desc field  
- Write it into tmux session option  

### Logic Flow

1. Identify session name  
2. Read @root  
3. Look for <root>/.tmux.md  
4. Parse first desc line  
5. Write:

tmux set-option -t SESSION @desc "value"

### Important Constraint

Do NOT use:

tmux set-option -s @desc

That sets server options and breaks isolation.

---

# 6. Session Creation Flow

Hook: after-new-session

Steps:

1. Capture initial working directory  
2. Set session root:

@root = pane_current_path  

3. Sync metadata

Result:

- Session linked to project directory  
- Metadata immediately available  

---

# 7. Session Switching Flow

Hook: client-session-changed

Steps:

1. Optional UI integrations  
2. Re-run metadata sync  

Purpose:

Keeps tmux in sync with filesystem metadata changes.

---

# 8. UI Layer (Session Selector)

Primary Interface:

prefix + b  

Uses:

tmux choose-tree  

Why choose-tree:

- Supports custom formatting  
- Supports per-row context  
- Supports hierarchical project layout  
- Allows metadata rendering  

### Display Format

<session name> — <description>

Example:

University — biomechanics research workspace  
Stock_Trading — factor models and backtesting  
Sandbox — tmux experiments  

---

# 9. Why choose-session is insufficient

choose-session:

- Cannot display custom fields  
- Cannot render per-session metadata  
- Cannot show descriptions  

Therefore choose-tree is required.

---

# 10. Hook Design Constraints

tmux allows only one hook per hook type.

Later hooks overwrite earlier ones.

Always merge commands into a single run-shell block.

---

# 11. Manual Maintenance Commands

Set root manually:

tmux set-option -t : @root "$PWD"

Then sync:

sync_session_desc.sh SESSION

---

Force refresh all sessions:

tmux list-sessions -F '#S' | while read s; do  
  sync_session_desc.sh "$s"  
done  

---

# 11.5. Usage Quickstart

1. Create `.tmux.md` in your project root:

   desc: My project workspace

2. Create or switch to the session.
3. Use `prefix + b` to open the chooser with descriptions.

---


# 12. Common Failure Modes

## All sessions show same description

Cause:

choose-tree formatting referencing current session context.

Fix:

Use row targeting:

#(tmux show-option -t '#{session_name}' -qv @desc || echo '(no desc)')


## Description not appearing

Checklist:

- .tmux.md exists  
- desc field exists  
- @root set  
- sync ran  
- no -s flag used  

---

# 13. Debugging Checklist

Verify root:

tmux show-option -t : -qv @root  

Verify description:

tmux show-option -t : -qv @desc  

Inspect metadata:

cat .tmux.md  

Test parser:

grep '^desc:' .tmux.md  

---

# 14. Extension Ideas

Future additions supported by this architecture:

- Tags  
- Priority levels  
- Categories  
- Layout templates  
- Startup scripts  
- Git metadata  
- LLM workspace hints  
- README previews  

---

# Summary

This system transforms tmux from a terminal multiplexer into a project-aware workspace manager.

Filesystem holds truth.  
tmux provides UI.  
Metadata remains portable and automation-friendly.
