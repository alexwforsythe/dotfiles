# Backlog

Small follow-up tasks that aren't worth an inline `@todo`. Each item names the
file, the problem, and the next step.

- [ ] **Frozen PATH in mise activation.** `gen/mise-activate.zsh` embeds a
      build-time `export PATH='…'` (it includes VS Code extension dirs) that
      every interactive shell then starts with. Regenerate it without the frozen
      PATH. See `src/dot_config/shell/zsh/run_after_build.zsh:150-156`.
- [ ] **mise tools outside interactive zsh.** Hooks and apps launched from the
      Dock (Claude Code, VS Code) don't run zsh startup files, so mise tools are
      missing from their PATH. Candidates: `mise activate --shims` in `.zshenv`
      and a bash login file, or `launchctl setenv PATH`. Afterwards, remove the
      mise shims fallback from `src/dot_claude/hooks/executable_*.sh`.
- [ ] **Reindent 4-space shell files.** `.editorconfig` now sets 2 spaces for
      shell files, so the first Claude edit to an older file reindents the whole
      file. Run `shfmt -w` over them once in a separate commit.
- [ ] **Vendored vimrc.** `src/dot_vimrc` is a copy of amix/vimrc, so the new
      `vim.md` rules push Claude to rewrite vendored code. Decide whether to own
      or replace it.
- [ ] **Remove the Dotbot config.** `install.conf.yaml` is an unused leftover
      from before chezmoi. Check that the current dotfiles (chezmoi, `Brewfile`,
      run scripts) do everything it lists, such as macOS defaults, iTerm2
      prefs folder, Homebrew, and skhd/yabai services. Add whatever is missing
      elsewhere, then delete the file and the Dotbot mentions in `CLAUDE.md`.
