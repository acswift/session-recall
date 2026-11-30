
<!-- vim: set foldmethod=marker fmr=###,--- :-->

# session-recall

A lightweight skill+hook to give Claude Code continuity at launch — no more startup amnesia.

---
### The Problem

Every Claude Code session starts from nothing. Yesterday you spent an hour deciding how to license a project, and today, in a different folder, Claude has never heard of it. You explain it all again, and so does Claude.

`--continue` brings back one whole conversation, which is much more than you need and only works in the folder it came from. What you usually want is what a colleague would want after a weekend: a few lines on where things stand.

---
### What It Does

You end a session you care about with `/bye`. Claude writes two short notes:

- a dated entry in `RECALL.md` in the project folder: what's done, where things stand, the very next step
- one entry for this project in `~/.claude/recall-global.md`, a list of your 15 most recent projects, 300 characters each

The next time you start Claude Code, in any folder, a hook reads both files into the session before you type anything. Claude starts out knowing what you've been doing everywhere, and the details of the folder you're in.

Without it:

```
> where were we?
I don't have any record of previous sessions. Could you tell me what you were working on?
```

With it:

```
> where were we?
On the 20th the tide chart started reading the station from the URL. You were going to check
narrow screens and then upload. Separately, you settled on MIT + CC BY 4.0 for the photo app
yesterday, if that matters here.
```

Quick sessions that you end with a plain `/exit` leave nothing behind. `/bye` is your way of saying "this mattered, I'll be back."

---
### Install

You need Claude Code and bash (macOS and Linux have it; on Windows, use WSL or Git Bash).

```
git clone https://github.com/acswift/session-recall.git
cd session-recall
mkdir -p ~/.claude/skills/bye ~/.claude/hooks
cp skills/bye/SKILL.md ~/.claude/skills/bye/
cp hooks/session-start.sh ~/.claude/hooks/
```

Then add the hook from `settings-snippet.json` to `~/.claude/settings.json`. If that file doesn't exist yet, copy the snippet as is. If it does, merge the `"hooks"` block into it by hand — and if you already have a `SessionStart` hook, add this one to its list rather than replacing it.

Start a new session, do something worth remembering, and type `/bye`.

---
### How It Works

There are three pieces, all plain text you can read in a few minutes:

- `skills/bye/SKILL.md` — instructions Claude follows when you type `/bye`
- `hooks/session-start.sh` — prints the two recall files; Claude Code adds whatever a `SessionStart` hook prints to the new session's context
- `settings-snippet.json` — tells Claude Code to run that script at every startup

`RECALL.md` keeps a week of entries for one folder. `recall-global.md` keeps one entry per project, newest first, and each entry includes the project's path. So when a topic from another project comes up, Claude knows where to look, and can read that folder's `RECALL.md` for the details.

The skill also watches for decisions that outlast a project, like a license you'll always use or a naming convention, and offers to add them to `~/.claude/CLAUDE.md`, where they'll never age out of the list.

The `examples/` folder shows what both files look like after a few sessions.

---
### What It Doesn't Do

On purpose, it doesn't:

- save conversations — only the few lines you'd want back
- search, embed, or index anything; there's no database and nothing to install beyond copying three files
- run on every exit — only when you say `/bye`

The whole global list is about 4,500 characters at most, roughly 1,100 tokens: a very small part of what Claude Code loads at every startup anyway.

---
### Using It

RECALL.md files are plain markdown, so read them, edit them, or delete them whenever you like. Some people commit them to the project's repo, others add them to `.gitignore`. Note that both files may name private paths and projects; check before you push one somewhere public.

---
### License

MIT — see [LICENSE](LICENSE).
