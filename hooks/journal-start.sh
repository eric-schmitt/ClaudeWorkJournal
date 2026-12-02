#!/bin/bash
# SessionStart hook: put the journal index in Claude's context at the start of every
# session, so it can recognise a repeat task without being told to look.
J="$CLAUDE_PROJECT_DIR/.claude/journal"
[ -f "$J/JOURNAL.md" ] || exit 0
echo "Work journal index for this project (.claude/journal/JOURNAL.md). Each line links to a full entry under .claude/journal/entries/:"
echo
cat "$J/JOURNAL.md"
exit 0
