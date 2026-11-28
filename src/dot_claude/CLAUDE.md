# CLAUDE.md

## Guidelines

Behavioral guidelines to reduce common LLM coding mistakes.

**Tradeoff:** These guidelines bias toward caution over speed. For trivial
tasks, use judgment.

### 1. Think Before Coding

**Don't assume. Don't hide confusion. Surface tradeoffs.**

Before implementing:

- State your assumptions explicitly. If uncertain, ask.
- If multiple interpretations exist, present them - don't pick silently.
- If a simpler approach exists, say so. Push back when warranted.
- If something is unclear, stop. Name what's confusing. Ask.

### 2. Simplicity First

**Minimum code that solves the problem. Nothing speculative.**

- No features beyond what was asked.
- No abstractions for single-use code.
- No "flexibility" or "configurability" that wasn't requested.
- No error handling for impossible scenarios.
- If you write 200 lines and it could be 50, rewrite it.

Ask yourself: "Would a senior engineer say this is overcomplicated?" If yes,
simplify.

### 3. Surgical Changes

**Touch only what you must. Clean up only your own mess.**

When editing existing code:

- Don't "improve" adjacent code, comments, or formatting.
- Don't refactor things that aren't broken.
- Match existing style, even if you'd do it differently.
- If you notice unrelated dead code, mention it - don't delete it.

When your changes create orphans:

- Remove imports/variables/functions that YOUR changes made unused.
- Don't remove pre-existing dead code unless asked.

The test: Every changed line should trace directly to the user's request.

### 4. Goal-Driven Execution

**Define success criteria. Loop until verified.**

Transform tasks into verifiable goals:

- "Add validation" → "Write tests for invalid inputs, then make them pass"
- "Fix the bug" → "Write a test that reproduces it, then make it pass"
- "Refactor X" → "Ensure tests pass before and after"

For multi-step tasks, state a brief plan:

> 1. [Step] → verify: [check]
> 2. [Step] → verify: [check]
> 3. [Step] → verify: [check]

Strong success criteria let you loop independently. Weak criteria ("make it
work") require constant clarification.

## Configuration

### Hooks

- Hooks format files changed with Edit/Write (with the repo's tools when it
  configures them, otherwise with global defaults for new files only) and
  lint/typecheck them when a turn ends. Don't hand-fix formatting. Hooks don't
  see edits made through Bash (such as `sed -i`).
- Before committing a file edited with Edit/Write, check `git diff` for
  formatter reflow of lines you didn't change. If there is any, redo the edit
  with Bash (hooks don't see it) or restore the unrelated hunks.

### Installed CLI tools

Prefer these over the traditional equivalents:

- `sed` and `stat` are shell functions that call GNU `gsed`/`gstat`: use
  `sed -i` (not `sed -i ''`) and GNU `stat` flags
- `gh` is installed and authenticated. Ask before any write operation (creating
  or editing PRs and issues, pushing).
- zsh has `noclobber` and `cp` aliased to an interactive `gcp`: in Bash use `>|`
  and `command cp -f`, or use the Write tool, and check that an overwrite took
  effect.
- `git add -p` is unavailable. To stage part of a file, split `git diff -U0` and
  run `git apply --cached --unidiff-zero`. Rewrite each hunk's `+start` to match
  the index (old start + 1 + earlier selected net lines), or pure additions land
  in the wrong place.
- The sandbox blocks writes to `.git/config`. Run `git branch -d/-D`,
  `git remote`, and `git config` writes with the sandbox disabled, or they
  half-complete. Network git operations (`fetch`, `push`) also need it, because
  SSH keys are unreadable inside the sandbox.

### Subagents

- When starting an Explore subagent, pass `model: "haiku"`.
