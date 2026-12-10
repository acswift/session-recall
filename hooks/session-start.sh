#!/bin/bash
#
# Runs when a Claude Code session starts, from the SessionStart hook in
# ~/.claude/settings.json. Whatever it prints is added to Claude's context.
#
#   recall-global.md   one entry per project, from /thanks in any folder
#   RECALL.md          this folder's own recent history, if it has one

GLOBAL="$HOME/.claude/recall-global.md"
LOCAL="RECALL.md"

# Called from the last line: bash can't call a function it hasn't read yet.
main() {
  print_global
  print_local
}

# The big picture: what's been happening in every project.
print_global() {
  [ -f "$GLOBAL" ] || return 0

  printf 'Recent projects, from every folder (%s).\n' "$GLOBAL"
  printf 'When a topic touches one of them, read that folder'\''s RECALL.md for details.\n\n'
  cat "$GLOBAL"
  printf '\n\n'
}

# The details for the folder the session started in.
print_local() {
  [ -f "$LOCAL" ] || return 0

  printf 'Picking up from last session in this folder:\n\n'
  cat "$LOCAL"
}

main "$@"
