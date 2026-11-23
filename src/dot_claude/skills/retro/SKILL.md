---
name: retro
description:
  Audit the current session for friction, repeated corrections, and missed
  checks, then propose minimal CLAUDE.md rules or hooks before /clear.
disable-model-invocation: true
---

Analyze our conversation history from this session to identify friction points,
wasted turns, or mistakes that could be prevented automatically in future
sessions.

## What to Look For

1. **Repeated Corrections:** Anything you had to be told twice (style,
   libraries, file paths, commands, scope creep).
2. **Missed Verification:** Bugs, type errors, or broken tests that a
   `PostToolUse` or `Stop` hook would have caught immediately.
3. **Tool / Permission Friction:** Commands that stalled on approval or
   inefficient search/read patterns.

## Output Rules

Propose **at most 3** concrete, high-leverage improvements. Skip trivial or
one-off issues. For each proposal, specify:

- **Target:** (`./CLAUDE.md`, `~/.claude/CLAUDE.md`, or `.claude/settings.json`
  hook)
- **Trigger / Friction:** 1 sentence on what went wrong in this session.
- **Exact Diff / Snippet:** The exact 1–3 line rule or JSON hook config to add.

End by asking: _"Which of these (e.g., 1, 2, all, or none) should I apply before
you run `/checkpoint`?"_
