#!/bin/bash

# vim: set foldmethod=marker fmr=\#—,\#\# :

#:::::::::::::::::::::::::::::::::::::::: session-start.sh

#———————————————————————————————————————— usage
#
#   run by the SessionStart hook in ~/.claude/settings.json, in the folder the
#   session starts in; whatever it prints is added to Claude's context
#
#   recall-global.md   one entry per project, from /thanks in any folder
#   RECALL.md          this folder's own recent history, if it has one

GLOBAL="$HOME/.claude/recall-global.md"
LOCAL="RECALL.md"

#:::::::::::::::::::::::::::::::::::::::: functionality

#———————————————————————————————————————— main()
#
#   only defined here — bash can't call a function it hasn't read yet, so the
#   line that starts it is at the end of the file

main(){
  print_global
  print_local
}
##

#:::::::::::::::::::::::::::::::::::::::: worker functions

#———————————————————————————————————————— print_global
#
#   the big picture first: what's been happening in every project

print_global(){
  [ -f "$GLOBAL" ] || return 0

  printf 'Recent projects, from every folder (%s).\n' "$GLOBAL"
  printf 'When a topic touches one of them, read that folder'\''s RECALL.md for details.\n\n'
  cat "$GLOBAL"
  printf '\n\n'
}
##
#———————————————————————————————————————— print_local
#
#   then the details for the folder we're in

print_local(){
  [ -f "$LOCAL" ] || return 0

  printf 'Picking up from last session in this folder:\n\n'
  cat "$LOCAL"
}
##

#:::::::::::::::::::::::::::::::::::::::: start

main "$@"

#:::::::::::::::::::::::::::::::::::::::: fin

