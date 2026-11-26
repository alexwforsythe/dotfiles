---
paths:
  - "**/*.sh"
  - "**/*.bash"
  - "**/*.zsh"
  - "**/.zsh*"
  - "**/.bash*"
  - "**/dot_z*"
  - "**/dot_bash*"
  - "**/executable_*"
---

# Shell

Based on the Google Shell Style Guide plus Zsh and POSIX practice.

## Scripts vs Sourced Files

- Start executables with `#!/usr/bin/env bash` (or `zsh`, or `sh`).
- Use `set -euo pipefail` (zsh: `setopt err_exit no_unset pipe_fail`) when the
  script should abort on the first failure. Omit `-e` when the script handles
  exit codes itself.
- Never `set -e` or `exit` in sourced files (rc files, plugins, completions);
  `return` instead. Start zsh functions with `emulate -L zsh`.

## Safety

- Quote every expansion: `"$var"`, `"$(cmd)"`, `"${arr[@]}"`. Use `${var:-}` for
  possibly unset variables under `nounset`.
- Use `[[ … ]]` over `[`, `$(…)` over backticks, and `(( … ))` for arithmetic.
- Avoid `eval`. Build argument lists in arrays, not strings.

## Functions & Errors

- Declare function variables with `local`, separately from command-substitution
  assignment (`local x; x=$(cmd)`) so the exit status isn't masked.
- Use `lower_snake_case` for functions and variables, `readonly UPPER_CASE` for
  constants. Give standalone executables with several functions a `main "$@"`
  entry point.
- Send diagnostics to stderr (`>&2`), exit with meaningful non-zero codes, and
  check return values.
- Create temporary files with `mktemp` and clean up with `trap … EXIT`.

## Portability & Performance

- Keep `#!/bin/sh` scripts POSIX: no `[[`, arrays, or `local`.
- Prefer builtins and parameter expansion over `sed`, `awk`, and `basename`
  subprocesses. Use `command -v`, not `which`.
- Avoid `cd`; use a subshell or a `-C` flag.
