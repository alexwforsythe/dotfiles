---
paths:
  - "**/*.vim"
  - "**/.vimrc"
  - "**/dot_vimrc"
  - "**/vimrc"
---

# Vim Script

Based on the Google Vimscript Style Guide, minus its maktaba plugin conventions.

- Declare functions with `function!` and `abort`.
- Throw exceptions instead of echoing errors. Match error codes in `catch`, not
  message text.
- Always write scope prefixes: `g:`, `s:`, `a:`, `l:`. Keep helpers script-local
  with `s:`.
- Use `normal!` instead of `normal`. Use the `noremap` family, never plain
  `map`.
- Put every autocommand in an `augroup` that starts with `autocmd!`.
- Compare with case-explicit operators (`==#`, `==?`, `=~#`) and make regex
  magic explicit (`\v`, or `\m\C`).
- Prefer single-quoted strings; use double quotes only for escapes.
- Spell out option names (`tabstop`, not `ts`). Use `setlocal` and `&l:` for
  buffer-specific options.
- Prefer `search()` and other functions over `:substitute` in scripts.
