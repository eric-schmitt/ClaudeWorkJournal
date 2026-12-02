#!/bin/bash
# Stop hook: if files were changed this session and the journal index hasn't been
# updated since, refuse to end the turn once and tell Claude to write the entry.
J="$CLAUDE_PROJECT_DIR/.claude/journal"
input=$(cat)
sid=$(jq -r '.session_id' <<<"$input")
active=$(jq -r '.stop_hook_active // false' <<<"$input")
marker="$J/.pending-$sid"

[ -f "$marker" ] || exit 0                       # nothing changed, nothing owed

if [ -f "$J/JOURNAL.md" ] && [ "$J/JOURNAL.md" -nt "$marker" ]; then
  rm -f "$marker"                                # entry written after the edits: done
  exit 0
fi

if [ "$active" = "true" ]; then
  rm -f "$marker"                                # already asked once; don't loop
  exit 0
fi

jq -n '{decision: "block",
        reason: "Files were changed this session but .claude/journal/JOURNAL.md has not been updated. Before finishing, write the journal entry for this task as described in CLAUDE.md (new file in .claude/journal/entries/ from _TEMPLATE.md, plus one index line in JOURNAL.md). If the changes were trivial and not worth an entry, add a one-line index entry anyway so the record is complete."}'
