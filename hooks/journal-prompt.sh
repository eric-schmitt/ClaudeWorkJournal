#!/bin/bash
# UserPromptSubmit hook: record every command you give Claude, verbatim, with a timestamp.
# This is the raw record; the summarized record lives in .claude/journal/entries/.
J="$CLAUDE_PROJECT_DIR/.claude/journal"
mkdir -p "$J"
jq -r --arg ts "$(date -u +%Y-%m-%dT%H:%M:%SZ)" \
  '"\($ts)  [\(.session_id[0:8])]  " + (.prompt | gsub("\n"; "⏎ "))' >> "$J/prompts.log"
exit 0
