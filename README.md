# Claude Code work journal

A per-project journal of what you asked Claude to do and how it did it, with a rule
that makes Claude ask "do you want this done the same way as last time?" when a
task of the same kind comes up again.

Requires `jq`.

## Install

Copy the `.claude/` folder into the root of your project (merge if you already have one):

```
.claude/
├── settings.json            # registers the four hooks (merge into yours if it exists)
├── rules/work-journal.md    # the instructions Claude follows (loads every session)
├── hooks/
│   ├── journal-start.sh     # SessionStart: injects the index into context
│   ├── journal-prompt.sh    # UserPromptSubmit: logs every prompt verbatim
│   ├── journal-mark-dirty.sh# PostToolUse on Edit/Write: notes that files changed
│   └── journal-stop.sh      # Stop: refuses to end the turn until the entry is written
└── journal/
    ├── JOURNAL.md           # the index (one line per task)
    ├── prompts.log          # created by the hook
    └── entries/
        ├── _TEMPLATE.md
        └── _EXAMPLE-componentize-product-card.md   # delete after your first real entry
```

Run `chmod +x .claude/hooks/*.sh`, start a new `claude` session in the project,
and type `/hooks` to confirm the four hooks are listed.

Commit `.claude/` to the repo if you want the journal shared with your team,
or add `.claude/journal/` to `.gitignore` to keep it personal.

## How it works

1. **During a task**, nothing visible happens. Every prompt is appended to
   `journal/prompts.log`, and any Edit/Write sets a per-session "entry owed" marker.
2. **When Claude tries to finish** a turn in which files changed, the Stop hook
   checks whether `JOURNAL.md` was updated after those changes. If not, it blocks
   once with a reason, and Claude writes the entry (request, discussion/decisions,
   actions, reusable pattern) and the index line, then finishes. Trivial turns with
   no file changes are never interrupted.
3. **At the next session start**, the index is injected into context. The rule in
   `rules/work-journal.md` tells Claude: before starting a task, look for an earlier
   task of the same *kind*; if there is one, read its entry and ask whether to do
   it the same way, summarizing the earlier approach in a few lines, and wait.

So: componentize component 1 → entry written. Ask to componentize component 2 →
Claude says "Last time you had me do X, Y, Z. Same way?" before touching anything.

## Tuning

- The "ask first" behaviour and the entry format are plain text in
  `rules/work-journal.md`; edit them to taste.
- To journal commands too (not just file edits), add `Bash` to the
  `PostToolUse` matcher in `settings.json`: `"Edit|Write|NotebookEdit|Bash"`.
- If the Stop hook ever gets in the way, remove its block from `settings.json`;
  the rule still asks Claude to write entries, just without enforcement.
- Once you've said "same way" twice for a kind of task, the rule has Claude offer
  to turn the pattern into a project skill (`.claude/skills/<kind>/SKILL.md`) so
  you can invoke it directly.
