# session-recall

[![lint](https://github.com/acswift/session-recall/actions/workflows/lint.yml/badge.svg?branch=main)](https://github.com/acswift/session-recall/actions/workflows/lint.yml)

A lightweight skill+hook to give Claude Code continuity at startup — no more launch amnesia.

![Claude Code starting a fresh session — no recollection of the last one](images/claude-capture.png)

## The Problem

Every Claude Code session starts with nothing.

For example, one day I spent an hour with Claude deciding how to license a project. The next day I needed to make a similar decision about a different project and Claude had no memory of our previous conversation.

I had to explain everything all over again in order to discuss information that any human could have pulled up instantly.

It's possible to launch with `--continue`, but that brings back the whole context — it's more than I want, consumes a bunch of tokens, and only works in the original folder.

**I wanted to come back to a coworker who knows what we're working on, anywhere on my system.**

## The Solution

This repo gives Claude a useful and lightweight memory.

If your session isn't worth remembering, end with `/exit`, as usual.

However, if you want Claude to remain aware of what you've accomplished, type `/thanks` before ending the session.

Claude will write two short notes:

- a **dated entry** in the current folder, in `./RECALL.md`: what's done, where things stand, next steps
- a **project entry** in `~/.claude/recall-global.md`, containing the 15 most recent projects (about 300 characters each)

When you start Claude Code in *any* folder, Claude reads both files into the session before you type anything.

**Claude launches with awareness of the project you're in, as well as a good idea of what you've been doing everywhere else.**

A (real) example:

```text
> where were we?

You're on branch dev, where LUT color maps have replaced the old gradient maps, there are
new tutorial screens, and Image Defaults gained a Saturation row (820314a). That last commit
is installed on the 17 Pro but not pushed yet, so next we check that the Image Defaults pane
still fits with five rows, then push dev whenever you want a TestFlight build.
```

## Installation

Requires **Claude Code** and **Bash**:

```bash
git clone https://github.com/acswift/session-recall.git
cd session-recall
mkdir -p ~/.claude/skills/thanks ~/.claude/hooks
cp skills/thanks/SKILL.md ~/.claude/skills/thanks/
cp hooks/session-start.sh ~/.claude/hooks/
```

Add the hook from `settings-snippet.json` to `~/.claude/settings.json`:

- if that file doesn't exist yet, copy the snippet as is
- if it does, merge the `"hooks"` block into it by hand
- if you already have a `SessionStart` hook, add this one to the list instead of replacing it

Then try it out:

1. start a new session
2. do something worth remembering
3. type `/thanks` (you'll still type `/exit` afterwards)

## How It Works

There are three pieces, all easy to read:

- `skills/thanks/SKILL.md` — instructions followed when you type `/thanks`
- `hooks/session-start.sh` — runs when a session starts and feeds the two recall files to Claude before you type anything
- `settings-snippet.json` — tells Claude Code to run that script at every startup

The two recall files:

- `RECALL.md` keeps a week of entries for one folder.
- `recall-global.md` keeps one entry per project, newest first, and each one includes the project's path. So when a topic from another project comes up, Claude knows where to look, and can read that folder's `RECALL.md` for the details.

Claude also watches for decisions that could outlast the project, like a license you'll always use, or a naming convention, and offers to add them to `~/.claude/CLAUDE.md` so they'll be permanently available.

The `examples/` folder shows what both files look like after a few sessions.

## What It Doesn't Do

`session-recall` does not:

- save conversations — only the few lines you'd want back
- search, embed, or index anything; there's no database and nothing to install beyond copying two files and adding a few lines to your settings.
- run on every exit — only when you say `/thanks`

The whole global list is under 6,000 characters at most, or about 1,500 tokens; a very small part of what Claude Code loads at startup anyway.

## Using It

`RECALL.md` files are plain markdown, so you can read them, edit them, or delete them as you like.

Depending on the project, it can be appropriate to commit them or simply add them to `.gitignore`.

*Note that both files may name private paths and projects; check before you push to a public repo.*

## License

MIT — see [LICENSE](LICENSE).
