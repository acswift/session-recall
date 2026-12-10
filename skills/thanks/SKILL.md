---
description: writes a brief RECALL.md entry for this folder, and updates this project's entry in ~/.claude/recall-global.md, so the next session isn't starting from a blank slate
disable-model-invocation: true
---

# /thanks

## what /thanks means

The user runs /thanks to say "this was important and I'll be coming back to it". Quick sessions end with a plain /exit and leave no trace, on purpose.

Use the directory the session started in (the "Primary working directory" from the environment context — not wherever `cd` may have moved to since).

## 1. this folder's RECALL.md

- prepend a short entry (2-4 sentences: what's done, where things stand, the very next step) dated with today's date — newest entry first
- before writing, delete any existing entries older than 7 days
- if RECALL.md doesn't exist yet, create it

RECALL.md is not a project log. It exists only so the next session in this folder doesn't start from a blank slate, so keep it short.

## 2. the global list, ~/.claude/recall-global.md

This is read at the start of every session in every folder, so that a topic from one project isn't brand new when it comes up in another.

- one entry per project, matched by its folder path: replace this project's entry if there is one, and move it to the top of the list
- format, two lines:

  ```markdown
  - **name** · YYYY-MM-DD · `/full/path/to/folder`
    summary
  ```

- name is the folder's name, unless the folder holds something better known by another name (a session in the home folder → what it was about, e.g. "web server move")
- summary is at most 300 characters: what was worked on, any decision another project might care about (and what it was), and the next step if there is one
- keep at most 15 entries; drop from the bottom
- if the file doesn't exist yet, create it with a `# Recent Projects` heading

If `~/.claude` or the file is a symlink, write through it — never replace a symlink with a real file or folder.

## 3. decisions that outlast the project

If the session settled something that applies beyond this project — a license choice, a naming or code convention, a way the user likes to work — it shouldn't only live in a list that ages out. Propose adding it to ~/.claude/CLAUDE.md: show the exact text and which section it goes in, and ask.

If nothing qualifies, say nothing about it.

## finishing

Steps 1 and 2 are written without asking anything. If step 3 asked a question, wait for the answer and act on it. Then end the response with: type /exit to close
