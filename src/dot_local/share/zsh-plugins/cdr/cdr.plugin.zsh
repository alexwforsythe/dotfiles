#!/usr/bin/env zsh
# shellcheck shell=bash

#
# cdr: sets up the cdr command to track and jump to recent directories.
#
# https://zsh.sourceforge.io/Doc/Release/User-Contributions.html#Recent-Directories
#

# Enable the cdr command.
autoload -Uz cdr chpwd_recent_dirs add-zsh-hook
add-zsh-hook chpwd chpwd_recent_dirs

# Make recent dirs available via dynamic dir name syntax. Works with any
# command. Examples:
#  - ~ for named dirs
#  - ~[ for recent dir index
#  - ~[1 for first recent dir, etc.
add-zsh-hook -Uz zsh_directory_name zsh_directory_name_cdr

# Max dirs to store. The current dir is excluded, so the number of completion
# dirs will be 1 less. Target 15 for 3-column layout.
zstyle ':chpwd:*' recent-dirs-max 16

# Fall through to cd completion if the arg is not an index. Appropriate if using
# cdr as a replacement for cd.
zstyle ':chpwd:*' recent-dirs-default true

# Display both recent-dirs and directories in the completion menu. Appropriate
# if using cdr as a replacement for cd. Setting this to any value causes recents
# to be displayed under the recent-dirs tag instead of dir-index, which appears
# as dir names in the normal completion menu instead of a vertical list.
#
# Disabled: we want the vertical list for easier cycling. Showing both sets of
# completions isn't necessary because we're using zoxide as our cd replacement,
# and cdr will still fall back to cd completion anyway.
# zstyle ':completion:*:*:cdr:*:*' recent-dirs-insert both
