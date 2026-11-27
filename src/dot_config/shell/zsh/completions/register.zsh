#!/usr/bin/env zsh
# shellcheck shell=bash

#
# completions/register.zsh: adds external completion definitions (e.g. homebrew)
# to fpath so they will be picked up by the completion system.
#  - Should be loaded before any plugins that might call compinit, e.g.
#    zsh-autocomplete
#
# @todo I needed to run these commands to fix zcompinit security issues from
# docker completions:
#
#     compaudit | xargs chown -R "${(%):-%n}" # username
#     compaudit | xargs chmod go-w
#

#
# homebrew
#
# Register homebrew completions so they'll be loaded by the completion plugin.
#  - completions/zsh: completions for the brew command
#  - share/zsh/site-functions: completions for commands installed via brew
#  - share/bash-completion/completions: bash completions in zsh format (in case
#    one isn't defined in zsh/site-functions)
#

# @todo these will be prepended after functions/, putting them at a higher
# priority which we don't want
#  - rename file to completions.zsh in shell/zsh
#  - move completion funcs back to shell/zsh/completions
#  - manually add completions to fpath in this file
if [ -n "$HOMEBREW_PREFIX" ]; then
  # shellcheck disable=1036,2128,2206
  fpath=(
    "$HOMEBREW_PREFIX"/completions/zsh(/N)
    "$HOMEBREW_PREFIX"/share/zsh/site-functions(/N)
    /usr/share/zsh/site-functions(/N)
    $fpath
    "$HOMEBREW_PREFIX"/share/bash-completion/completions
  )

  # The git completions installed by brew are worse than the default ones that
  # ship with zsh, so disable them via renaming.
  for f in _git git-completion.bash; do
    if [ -r "$HOMEBREW_PREFIX/share/zsh/site-functions/$f" ]; then
      mv -f "$HOMEBREW_PREFIX/share/zsh/site-functions/$f" "$HOMEBREW_PREFIX/share/zsh/site-functions/disabled_$f"
    fi
  done
fi
