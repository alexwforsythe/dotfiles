---
name: checkpoint
description:
  Fast pause-button checkpoint before stepping away or ending a session.
  Captures in-progress work, dirty files, and exact next action in
  .claude/CHECKPOINT.md.
disable-model-invocation: true
---

The user is stepping away mid-session and needs a fast, high-signal checkpoint
written to `.claude/CHECKPOINT.md` in the project root so they can run `/clear`
now and resume cold later with minimal token reload.

If `$ARGUMENTS` is non-empty, treat it as the user's raw mid-thought note,
partial prompt, or blocker to preserve prominently.

## Instructions

1. Briefly check `git status -s` and `git diff --stat` (do not read large files
   unless needed to clarify an incomplete edit).
2. Write `.claude/CHECKPOINT.md` (overwriting any previous version) following
   the exact structure below.
3. Keep the entire file under **35 lines**. Point to `spec.md` or modified file
   paths instead of pasting code or spec text.
4. Distinguish **Verified** state (tests/builds actually run) from **In-Progress
   / Unverified** edits.
5. After writing `.claude/CHECKPOINT.md`, confirm in one line:
   `Saved .claude/CHECKPOINT.md — safe to /clear.`

## Output Format

```markdown
# Session Pause Checkpoint

- **Spec / Objective:** <path to active spec.md or 1-line goal>
- **User's Note / Partial Thought:** <$ARGUMENTS, or "None">
- **Current Step:** <exact task or spec section in progress>
- **Working Tree State:** <summary of modified/untracked files & whether
  tests/build pass>
- **Decisions & Traps:** <any non-obvious choice or dead end from this session>
- **Resume Prompt:** <exact 1-sentence instruction for the next session to
  execute first>
```
