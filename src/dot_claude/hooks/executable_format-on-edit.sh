#!/usr/bin/env bash
# PostToolUse hook for Edit|Write. Formats the edited file with the repo's own
# tooling when it configures any, and with the global tools' defaults when the
# file is new. Existing files in repos without a formatter config are left alone
# so the diff only contains what Claude changed. Also records the path for
# verify-on-stop.sh.
#
# There is no `set -e`: a formatter that fails on a half-finished edit must not
# block editing, so every command may fail and the script always exits 0.
set -uo pipefail

# Hooks don't inherit interactive zsh, which is where mise adds its tools.
mise_shims=$HOME/.local/share/mise/shims
[[ -d $mise_shims ]] && PATH=$PATH:$mise_shims

# Prints the first directory at or above $1 that contains any of the names that
# follow it. $1 must be an absolute path.
find_up() {
  local dir=$1 name
  shift
  [[ $dir == /* ]] || return 1
  while :; do
    for name in "$@"; do
      if [[ -e $dir/$name ]]; then
        printf '%s\n' "$dir"
        return 0
      fi
    done
    [[ $dir == / ]] && return 1
    dir=${dir%/*}
    dir=${dir:-/}
  done
}

# Prints sh, bash, or zsh for shell files and nothing for anything else. The
# shebang wins over the file name.
shell_kind() {
  local file=$1 base=${1##*/} first=
  IFS= read -r first <"$file" 2>/dev/null
  case $first in
  '#!'*zsh*) echo zsh ;;
  '#!'*bash*) echo bash ;;
  '#!/bin/sh'* | '#!/usr/bin/env sh'*) echo sh ;;
  *)
    case $base in
    *.zsh | dot_zsh* | dot_zprofile | dot_zlogin | dot_zlogout | dot_zpreztorc) echo zsh ;;
    .zsh* | .zprofile | .zlogin | .zlogout) echo zsh ;;
    *.bash | dot_bash* | .bash*) echo bash ;;
    # Without a shebang the dialect is unknown, and bash is the most lenient.
    *.sh) echo bash ;;
    _*.* | [!_]*) ;;
    _*) echo zsh ;; # extensionless completion files such as _git
    esac
    ;;
  esac
}

# Succeeds for a file git doesn't track, or any file outside a git repo. These
# are files Claude just created, so there are no existing lines to disturb.
is_new_file() {
  local dir=${1%/*}
  git -C "$dir" rev-parse --is-inside-work-tree >/dev/null 2>&1 || return 0
  ! git -C "$dir" ls-files --error-unmatch -- "$1" >/dev/null 2>&1
}

# Succeeds when the repo opts in to ruff, so repos that don't use it keep their
# formatting.
ruff_configured() {
  local root
  find_up "$1" ruff.toml .ruff.toml >/dev/null && return 0
  root=$(find_up "$1" pyproject.toml) || return 1
  grep -q '^\[tool\.ruff' "$root/pyproject.toml"
}

# Succeeds when the nearest .editorconfig sets indentation under [*] or a
# shell-looking section. Without it shfmt falls back to tabs, which would
# rewrite the whole file. The section match is a heuristic, not a glob engine.
editorconfig_sets_indent() {
  local root
  root=$(find_up "$1" .editorconfig) || return 1
  awk '
    /^[[:space:]]*\[/ { section = $0; next }
    /^[[:space:]]*indent_(style|size)/ && section ~ /\[\*\]|\[\*\*\]|sh|dot_z|executable_/ { found = 1 }
    END { exit !found }
  ' "$root/.editorconfig"
}

command -v jq >/dev/null || exit 0
input=$(cat)
file=$(jq -r '.tool_input.file_path // empty' <<<"$input")
session=$(jq -r '.session_id // empty' <<<"$input")
[[ $file == /* && -f $file ]] || exit 0
# chezmoi templates contain Go template syntax that formatters can't parse.
[[ $file == *.tmpl ]] && exit 0

if [[ $session =~ ^[A-Za-z0-9_-]+$ ]]; then
  edits_dir=${TMPDIR:-/tmp}/claude-edits
  mkdir -p "$edits_dir" && printf '%s\n' "$file" >>"$edits_dir/$session"
fi

dir=${file%/*}
case $file in
*.go)
  command -v gofmt >/dev/null && gofmt -w "$file"
  ;;
*.ts | *.tsx | *.js | *.jsx | *.mjs | *.cjs | *.json | *.jsonc | *.md | *.mdx | *.html | *.css | *.scss)
  prettier=
  if root=$(find_up "$dir" node_modules/.bin/prettier); then
    prettier=$root/node_modules/.bin/prettier
  elif command -v prettier >/dev/null && {
    is_new_file "$file" ||
      find_up "$dir" .prettierrc .prettierrc.json .prettierrc.json5 .prettierrc.yaml \
        .prettierrc.yml .prettierrc.toml .prettierrc.js .prettierrc.cjs .prettierrc.mjs \
        prettier.config.js prettier.config.cjs prettier.config.mjs >/dev/null
  }; then
    prettier=prettier
  fi
  [[ -n $prettier ]] && "$prettier" --write --log-level error "$file" >/dev/null 2>&1
  ;;
*.py)
  if command -v ruff >/dev/null && { is_new_file "$file" || ruff_configured "$dir"; }; then
    ruff format --quiet "$file" >/dev/null 2>&1
    # F401 stays unfixed: ruff would delete an import Claude adds before using it.
    ruff check --fix --unfixable F401 --quiet "$file" >/dev/null 2>&1
  fi
  ;;
*)
  if [[ -n $(shell_kind "$file") ]] && command -v shfmt >/dev/null; then
    # shfmt reads indentation from .editorconfig only when given no flags.
    if editorconfig_sets_indent "$dir"; then
      shfmt -w "$file" >/dev/null 2>&1
    elif is_new_file "$file"; then
      shfmt -w -i 2 "$file" >/dev/null 2>&1
    fi
  fi
  ;;
esac

exit 0
