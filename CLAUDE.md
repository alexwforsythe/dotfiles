# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with
code in this repository.

## Overview

Personal dotfiles for macOS and Linux, managed with
[chezmoi](https://www.chezmoi.io). The repo itself lives at
`~/.local/share/dotfiles` (chezmoi's `sourceDir` is overridden in
`.chezmoi.toml.tmpl`). `.chezmoiroot` points chezmoi at `src/`, so only `src/`
is deployed to `$HOME`; everything else (`docs/`, `Brewfile`, `README.md`) is
repo-level.

There is no build or test suite. Verify changes by diffing and applying.

## Commands

```sh
chezmoi diff                 # preview what apply would change in $HOME
chezmoi apply                # deploy src/ to $HOME (also runs the zsh build, see below)
chezmoi apply ~/.zshrc       # apply a single target
time zsh -i -c exit          # shell startup time
ZPROF_ENABLE=1 zsh -i -c exit  # profile startup with zprof
zsh -i --sourcetrace -c exit   # list every sourced file
```

`install.conf.yaml` is an unused, never-completed leftover from Dotbot, which
chezmoi replaced. It remains only as a wish list of setup steps to check against
the current config before deleting it (see `docs/backlog.md`). Don't treat it as
working bootstrap code or edit it.

## chezmoi notes

- `src/.chezmoiexternals/*.toml` declare third-party downloads (plugins,
  completions, vim). Add or update them there instead of vendoring.
- `src/.chezmoiignore` skips compiled `*.zwc` files and `__pycache__`, which
  externals produce in their own directories and chezmoi would report as
  changes.
- In `.tmpl` files, literal `{{` must be escaped (see the `[merge]` block in
  `.chezmoi.toml.tmpl`).
- `run_onchange_*.tmpl` scripts re-run when an embedded hash changes, e.g.
  `tinty/run_onchange_sync.sh.tmpl` hashes `config.toml` so `tinty sync` runs
  when the theme config changes.
- `src/dot_claude` is the user's global `~/.claude` (CLAUDE.md, settings.json,
  rules, hooks, skills, agents). Editing it changes behavior for every project,
  not just this one.

## Git remotes

`origin` is public GitHub. `bitbucket` is the private mirror for anything that
shouldn't be public (such as work-specific branches). Never push private
branches to `origin`, and keep `main` identical on both remotes.

## tmux

Don't add tmux key bindings or shell aliases for tmux commands. The author's own
tmux-which-key plugin exposes them through menus; add new commands there.

## Global tool changes

Commit each change to a global tool (Brewfile entries, mise tools, externals) on
its own, and explain the reason in the commit message or in a comment next to
the change. Skip the explanation when the reason is obvious (for example, a tool
is no longer used) or when the commit only adds a new program with no related
changes elsewhere in the repo.

## Shell architecture

Shell configs are split so bash keeps a minimal but useful config alongside the
primary zsh one. Files in `src/dot_config/shell/` that avoid zsh-specific syntax
are shared by both shells; zsh-only config lives in `src/dot_config/shell/zsh/`.
Most shared files are `.sh` with a `#!/usr/bin/env bash` shebang. Move anything
without zsh-specific features into the shared files where reasonable. `env.sh`
uses `#!/usr/bin/env sh` so it can in principle be sourced by any POSIX shell
(not verified), so keep it POSIX-compatible.

Startup flow:

- zsh: `~/.zshenv` sources `env.sh`. `~/.zshrc` sources the generated
  `shell/zsh/gen/brew-shellenv.zsh`, then `shell/profile.sh`. The remaining zsh
  config is loaded through the `$plugins` list in `zsh/plugins.zsh` (see below).
  That list sources `zsh/*.zsh` files plus the shared `aliases.sh`;
  `zsh/fzf.zsh` sources the shared `fzf.sh`.
- bash: `~/.bash_profile` sources `~/.bashrc`. `~/.bashrc` sources `env.sh`,
  runs `brew shellenv`, sources `profile.sh`, then sets bash options and sources
  `fzf.sh` and `aliases.sh`.
- `shell/profile.sh` is shared by both shells. It loads `helpers.sh` (provides
  `log:debug`, `source:file`, `run:if-cmd`) and the tinty theme script, and sets
  terminal and tool env vars. It must stay cheap because it runs before the
  prompt is set up.

Prezto (`dot_zpreztorc`) modules and Powerlevel10k are loaded as entries in
`$plugins`, not through prezto's own init.

### Generated shell scripts (`run_after_build.zsh`)

`src/dot_config/shell/zsh/run_after_build.zsh` runs after every `chezmoi apply`.
It reads the `$plugins` list in `plugins.zsh` (a mix of config files, prezto
modules, and plugin directories) and generates scripts into
`$XDG_CONFIG_HOME/shell/zsh/gen/` (`load-plugins.zsh`, `brew-shellenv.zsh`,
`mise-activate.zsh`, `zoxide-init.zsh`). It also compiles scripts, plugins,
function digests, and the completions dump with `zrecompile`. This avoids `eval`
of command output at shell startup. Never edit files under `gen/`; change the
generator or its inputs and re-run `chezmoi apply`.

To add a zsh plugin: add it to a `src/.chezmoiexternals/*.toml` file (extracted
into `$XDG_DATA_HOME/zsh-plugins`), list it in `plugins.zsh`, then
`chezmoi apply`.
