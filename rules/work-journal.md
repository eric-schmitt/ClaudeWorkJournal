# Work journal

This project keeps a journal of every substantive task in `.claude/journal/`:

- `JOURNAL.md` — the index, one line per task. It is injected into context at session start.
- `entries/<date>-<slug>.md` — the full record of each task: the request, the discussion and decisions, the actions taken, and the reusable pattern.
- `prompts.log` — every prompt the user sent, verbatim (written by a hook; do not edit).

## Before starting a task

1. Look at the index for an earlier task of the same *kind* (the `kind` field: componentize, add-endpoint, migrate-table, and so on), or one whose title describes the same sort of work.
2. If there is one, read its entry file, then **ask before doing anything else**, in this shape:

   > Last time (*Componentize the product card*, 2026-11-20) you had me: extract the markup into `src/components/<Name>/<Name>.tsx` with a typed props interface, keep styles in a co-located `.module.css`, add a Storybook story, and export from `src/components/index.ts`. Do you want the <new thing> done the same way?

   Summarize the approach in 2–4 concrete lines drawn from the entry's "The pattern" section. Wait for the answer.
   - **Yes** → follow that pattern. Mention anything you had to do differently and why.
   - **No / partly** → ask what should differ, then proceed. Record the new choices in this task's entry.
3. If there is no comparable task, proceed normally.

Do not ask for trivial requests (a one-line fix, answering a question, running a command).

## When a task is finished

Before your final message of a task that changed files:

1. Create `.claude/journal/entries/YYYY-MM-DD-<slug>.md` from `entries/_TEMPLATE.md`. Fill every section. In "The pattern", write steps concrete enough that the next instance of this kind of task could be done by following them.
2. Append one line to `JOURNAL.md`:
   `- YYYY-MM-DD · <kind> · <Title> — <one-line approach> → entries/<file>.md`
3. If the task continues across several turns or sessions, update the same entry rather than creating a new one, and set `status` accordingly.

A Stop hook will not let the turn end while files were changed and the index hasn't been updated, so do this before you consider the task done.

## Promoting a pattern

When the user has said "the same way" twice for the same kind of task, offer once to turn the pattern into a skill in `.claude/skills/<kind>/SKILL.md`, so it can be invoked directly. Keep the journal entries either way.
