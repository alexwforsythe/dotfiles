# Backlog

The single list of open tasks for this repo. Inline `@todo` and `@audit` markers
referenced below are still in the source. Each item names the file and quotes
the marker text to search for (`grep -rnF "<text>" <file>`), because line
numbers go stale after any edit. When an item is done, delete its marker and
check its box in the same commit.

## Shell

### Startup and environment

- [ ] **Frozen PATH in mise activation.** `gen/mise-activate.zsh` embeds a
      build-time `export PATH='…'` (it includes VS Code extension dirs) that
      every interactive shell then starts with. Regenerate it without the frozen
      PATH. (`src/dot_config/shell/zsh/run_after_build.zsh`: "mise-activate")
- [ ] **mise tools outside interactive zsh.** Hooks and apps launched from the
      Dock (Claude Code, VS Code) don't run zsh startup files, so mise tools are
      missing from their PATH. Candidates: `mise activate --shims` in `.zshenv`
      and a bash login file, or `launchctl setenv PATH`. Afterwards, remove the
      mise shims fallback from `src/dot_claude/hooks/executable_*.sh`.
- [ ] Replace hard-coded paths (`~/.config`, etc.) with the XDG vars
      (`src/dot_config/shell/env.sh`: "replace all instances with these var")
- [ ] Decide whether `ZDOTDIR` should move to `~/.config/shell/zsh`
      (`src/dot_zshenv`: "maybe change this to ~/.config/shell/zsh")
- [ ] Confirm zsh options are set after plugins load so they aren't overridden
      (`src/dot_zshrc`: "Should be set after loading plugins")
- [ ] Load `workrc.sh` and fail silently when it doesn't exist
      (`src/dot_config/shell/zsh/plugins.zsh`: "uncomment and make it fail
      silently")
- [ ] Find why `prezto/tmux` triggers the nested sessions warning even when
      commented out (`src/dot_config/shell/zsh/plugins.zsh`: "no nested
      sessions")
- [ ] Generate the compdump at build time instead of on first shell startup;
      requires matching the interactive `fpath`
      (`src/dot_config/shell/zsh/run_after_build.zsh`: "maybe dump first")
- [ ] Measure shell startup with
      [zsh-bench](https://github.com/romkatv/zsh-bench) (add it to `PATH` as an
      external) before and after the `zsh-defer` and `fast-syntax-highlighting`
      experiments
- [ ] Evaluate the zsh4humans tips: tmux autostart, prompt at bottom, iTerm2
      shell integration, ssh teleportation, fzf tab repeat, recursive file
      completions, ZDOTDIR, Homebrew prefix (`README.md`: "zsh todos")

### Helpers

All in `src/dot_config/shell/helpers.sh`.

- [ ] Add `run:if-dir` ("run:if-dir")
- [ ] Measure `source:file` cost; it shows up in zprof ("seems to add up in
      zprof")
- [ ] Test `run-cmds` with commands containing spaces, or remove it ("test
      commands with spaces")

### Completions

- [ ] Fix compaudit permission errors from docker completions without manual
      `chown`/`chmod` (`src/dot_config/shell/zsh/completions/register.zsh`:
      "zcompinit security issues")
- [ ] Homebrew completion dirs get higher `fpath` priority than `functions/`;
      reorder (`src/dot_config/shell/zsh/completions/register.zsh`: "these will
      be prepended after functions/")
- [ ] Move post-compinit zstyles to `register.zsh`
      (`src/dot_config/shell/zsh/compsys.zsh`: "this is after compinit")
- [ ] Review `completeinword`, hiding empty groups, the setup check, and
      auto-selecting the first item (`src/dot_config/shell/zsh/compsys.zsh`:
      "when editing a previous word", "how to hide empty groups", "is this set
      up correctly", "auto-select first item")
- [ ] Update completion colors for the new fzf theme; fix the `messages` tag
      color (`src/dot_config/shell/zsh/compsys.zsh`: "update based on new fzf
      theme", "color not working")
- [ ] Pick a default from the compared options
      (`src/dot_config/shell/zsh/compsys.zsh`: "compare all these")
- [ ] Set `group-order` per command, e.g. git tag order for `gco`
      (`src/dot_config/shell/zsh/compsys.zsh`: "adjust tag/group order", "set
      group-order zstyle")
- [ ] Fix zoxide completion, which lists dirs like `cd`
      (`src/dot_config/shell/zsh/run_after_build.zsh`: "completion not working,
      just lists dirs like cd")
- [ ] Find a way to pass flags to the `_szstyle` completer
      (`src/dot_config/shell/zsh/completions/functions/_szstyle`: "flags can't
      be passed to the completer")
- [ ] Get carapace to accept a custom compdump path
      (`src/dot_config/carapace/bridge/zsh/dot_zshrc`: "update carapace to
      accept a custom compdump path")
- [ ] Fix the fzf-tab setting that doesn't work
      (`src/dot_config/shell/zsh/fzf-tab.zsh`: "@todo not working")

### Keybindings

All in `src/dot_config/shell/zsh/keybinds.zsh`.

- [ ] History menu doesn't open for `ls`, `rm`, `mv` with a trailing space
      ("history menu doesn't open for ls")
- [ ] Always use list menus so j/k make sense; share keybinds with fzf ("always
      use list menus")
- [ ] In the zsh-autocomplete history menu, vicmd `j` inserts the selection
      ("vicmd k works, but j inserts selection")
- [ ] Move the zsh-autocomplete-only widgets (`up-line-or-search`,
      `down-line-or-select`) into the plugin's config file and set plain
      defaults here, so disabling the plugin doesn't break keybinds

### fzf

All in `src/dot_config/shell/fzf.sh`.

- [ ] tmux menu for fzf commands ("tmux menu for invoking fzf commands")
- [ ] Fix the binding overridden by zsh ("not working, overridden by zsh
      binding")
- [ ] zoxide integration ("z integration")
- [ ] Start preview hidden or as default; fill out options; move header into
      preview ("start hidden", "fill this out", "move header stuff into
      preview")
- [ ] Add `.fdignore` and common excludes for find ("add fdignore")
- [ ] Default bindings: ctrl-e toggles `--exact`, ctrl-r switches fd to rg
      ("default binding ctrl-e", "set a default binding (ctrl-r)")
- [ ] Check whether `FZF_DEFAULT_COMMAND` ends up empty in the shell
      ("FZF_DEFAULT_COMMAND")
- [ ] Consider the ripgrep reload pattern from the fzf
      [ADVANCED.md](https://github.com/junegunn/fzf/blob/master/ADVANCED.md#ripgrep-integration)
      (search with `rg`, restart on change, open in vim)
- [ ] Fix the ctrl-y copy binding ("ctrl-y:execute-silent")
- [ ] Decide forgit vs custom completions ("use forgit or custom completions")
- [ ] Share option vars with bind commands and aliases ("convenient way to also
      alias", "not automatically shared with bind commands")

### forgit

All in `src/dot_config/shell/zsh/forgit.sh`.

- [ ] Support sh and zsh conditionally ("zsh or sh, conditionally")
- [ ] Review the aliases marked `@todo`: `gcb`, `gct`, `gco`, `grc`, `gclean`,
      `gbl`, `gfu` ("forgit_checkout_branch=gcb", "forgit_checkout_tag=gct",
      "forgit_checkout_commit=gco", "forgit_revert_commit=grc",
      "forgit_clean=gclean", "forgit_blame=gbl", "forgit_fixup=gfu")
- [ ] Add completions via a compdef file; make fzf-tab invoke forgit functions
      ("replace with compdef file", "need completions!!")

### Prompt

- [ ] Add p10k segments: ssh, root indicator; move vpn/load/mem/swap to tmux
      (`src/dot_config/shell/zsh/p10k.zsh`: "root indicator (sudo)")
- [ ] Refresh `p10k.zsh` against the current upstream `p10k-rainbow.zsh`. The
      config comes from a 2022 wizard run (see its header), and upstream has
      added segments such as `chezmoi_shell`, `cpu_arch`, and `yazi`.

## Terminal and tmux

- [ ] Convert log/info commands to aliases (`src/dot_tmux.conf`: "convert to
      aliases")
- [ ] Remove unneeded settings; recheck the setting that breaks sysstat
      (`src/dot_tmux.conf`: "what is needed here", "nevermind, breaks sysstat")
- [ ] Add `paste-buffer` to the menu (`src/dot_tmux.conf`: "add to menu")
- [ ] tmuxline: fix the setting that doesn't work, center when wide, dedupe
      styles into user options (`src/dot_config/tmux/tmuxline.tmux`: "@todo
      doesn't work", "center if really wide", "dedupe styles")
- [ ] tmuxline-new: set `fg` for `@s-a` and `@s-y`
      (`src/dot_config/tmux/tmuxline-new.tmux`: "set @s-a", "set @s-y")
- [ ] iTerm2 overwrites the whole prefs file, breaking the symlink (`README.md`:
      "iTerm2 overwrites entire file")

## Window management (macOS)

- [ ] `focus_space` doesn't fully work (`src/dot_skhdrc`: "only focus_space
      isn't fully working"). An old workaround that works with SIP enabled:
      focus the target display with `yabai -m display --focus`, then send ctrl+N
      to System Events with `osascript` (`key code` 18-29 for 1-0).
- [ ] Set up stackline for yabai stacks (`src/dot_skhdrc`:
      "AdamWagner/stackline")
- [ ] Label displays and spaces per app; automate focusing a space's display
      (`src/dot_yabairc`: "label displays, spaces", "automate focus space's
      display")
- [ ] Open an upstream issue to override the default gray color
      (`src/dot_yabairc`: "override the default color")

## Editors

- [ ] **Vendored vimrc.** `src/dot_vimrc` is a copy of amix/vimrc, so the
      `vim.md` rules push Claude to rewrite vendored code. Decide whether to own
      or replace it.
- [ ] Fix the setting that doesn't work; use `$HOME` in `plug#begin`; drop or
      fix vim-tpipeline (`src/dot_vimrc`: "@todo not working", "can we use
      $HOME", "vim-tpipeline")
- [ ] Obsidian theme: default font color option and other options (the `MyTheme`
      `private_theme.css` under `src/private_Library/`: "add an option to use
      default font color", "@todo option?", "@todo \*/")

## Packages and Tools

- [ ] Check whether `usage` is needed and mise completions are wired up
      (`Brewfile`: "is this needed for mise completions", "check that mise
      completions are wired up")
- [ ] Try `@latest` instead of the pinned zsh-autocomplete version
      (`src/.chezmoiexternals/zsh-plugins.toml`: "try @latest instead")
- [ ] Add a run-once script for mise `JAVA_HOME` integration on macOS
      (`src/dot_config/shell/profile.sh`: "enable mise java_home compatibility")
- [ ] Install tinty as a chezmoi external and mark the `current_scheme` file
      executable, then remove it from the `Brewfile` (`Brewfile`:
      "tinted-theming/tinted/tinty")
- [ ] Fix the tinty btop hook: BSD `sed -i`, quoting, `/` delimiter, chezmoi
      drift (`src/dot_config/tinted-theming/tinty/config.toml`: "fix this hook")
- [ ] Check whether tinted-terminal is still needed with tinted-shell
      (`src/dot_config/tinted-theming/tinty/config.toml`: "still needed with
      tinted-shell")
- [ ] btop can't find its theme at the configured path
      (`src/dot_config/btop/btop.conf`: "btop can't find it here")
- [ ] Templatize `.gitconfig` for XDG dirs and email (`src/dot_gitconfig`:
      "templatize this file")

## Dotbot Migration

From `install.conf.yaml`, referenced by each step's description or command. Use
`run_once_`/`run_onchange_` scripts so every step is idempotent
(`install.conf.yaml`: "make sure these are idempotent"), and split by use case,
e.g. shell-only vs. desktop per platform (`install.conf.yaml`: "split based on
use case").

- [ ] Bootstrap prerequisites (macOS): `xcode-select --install` and the Homebrew
      installer (`install.conf.yaml`: "Installing Xcode CLI tools", "Installing
      homebrew")
- [ ] Run `brew bundle` when `Brewfile` changes (`install.conf.yaml`:
      "Installing homebrew bundle"). The `wip-brew-install-script` branch has a
      draft `run_onchange_` template; its own notes say to use the `Brewfile`
      instead of `packages.yaml`, and to upgrade only when the file changes.
- [ ] Set macOS defaults: `ApplePressAndHoldEnabled false` (`install.conf.yaml`:
      "ApplePressAndHoldEnabled"; `README.md`: "manual settings")
- [ ] Set the iTerm2 `PrefsCustomFolder` to `~/.config/iterm2`, then fix the
      stale README step (`install.conf.yaml`: "PrefsCustomFolder"; `README.md`:
      "Set the config directory to")
- [ ] Start skhd and yabai services (`install.conf.yaml`: "Registering skhd",
      "Registering yabai"; `docs/skhd.md`: "brew services start skhd")
- [ ] Set zsh as the login shell (`install.conf.yaml`: "Making zsh the default
      shell")
- [ ] Install vim plugins with `PlugInstall` after the vim-plug external updates
      (`install.conf.yaml`: "Installing Vim plugins")
- [ ] Run `mise install` on apply; it replaces the nvm/npm steps
      (`install.conf.yaml`: "Installing Node.js LTS", "Installing npm packages")
- [ ] Add an upgrade command: `brew update && brew upgrade`, `mas upgrade`,
      `mise upgrade` (`install.conf.yaml`: "Updating homebrew packages",
      "Upgrading homebrew packages", "Upgrading App Store apps")
- [ ] **Remove the Dotbot config.** Once the items above are done, delete
      `install.conf.yaml` and the Dotbot mentions in `CLAUDE.md`.

## Linux/Debian Parity

- [ ] Add apt to the upgrade command: `apt update`, `apt upgrade`,
      `apt autoremove` (`install.conf.yaml`: "Updating packages", "Upgrading
      packages", "Pruning packages")
- [ ] Ignore macOS-only targets on Linux in `src/.chezmoiignore` (skhd, yabai,
      iTerm2, `Library/`)
- [ ] Guard macOS-only bootstrap steps on `.chezmoi.os`

## Audits and Cleanup

- [ ] **Reindent 4-space shell files.** `.editorconfig` sets 2 spaces for shell
      files, so the first Claude edit to an older file reindents the whole file.
      Run `shfmt -w` over them once in a separate commit.

## Projects

- [ ] **Publish the Vivaldi prefs tool.** The `vivaldi-prefs-2` branch has a
      script that migrates Vivaldi preferences between machines
      (`apps/vivaldi/prefs/`, last touched 2025-07). Update it for current
      Vivaldi, test it, and publish it as its own GitHub repo. Filter the
      history to `vivaldi/` and `apps/vivaldi/` first, because the branch also
      has work commits. In the same session, harvest the old copyq, lazygit, and
      Multitouch configs from the branch, then delete it.

## Docs

- [ ] Add README screenshots: shell, tmux, VS Code, Vivaldi (`README.md`: "add
      images")
- [ ] Document manual setup: SSH key generation and `gh` upload by hostname
      (`README.md`: "manual settings")
- [ ] Fill in README placeholders for apps, zsh, tmux, and vim plugins
      (`README.md`: "@todo apps", plus the bare `@todo` lines under the ZSH,
      tmux, and VIM lists)
- [ ] Fill in or remove the bare `@todo` above the checklist in `docs/skhd.md`
