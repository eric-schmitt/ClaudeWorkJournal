#!/bin/bash
# PostToolUse hook on Edit|Write|NotebookEdit: note that this session changed files,
# so the Stop hook knows a journal entry is owed. Edits to the journal itself don't count.
J="$CLAUDE_PROJECT_DIR/.claude/journal"
input=$(cat)
path=$(jq -r '.tool_input.file_path // ""' <<<"$input")
case "$path" in *"/.claude/journal/"*) exit 0;; esac
sid=$(jq -r '.session_id' <<<"$input")
mkdir -p "$J"
touch "$J/.pending-$sid"
exit 0
