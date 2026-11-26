#!/usr/bin/env bash
# Stop hook. Runs fast static checks on the files Claude edited this session
# (recorded by format-on-edit.sh) and exits 2 with diagnostics on stderr so
# Claude fixes them before finishing. Files Claude never touched are not
# checked, so unrelated work in the tree can't block a turn.
#
# There is no `set -e`: every check must run even if an earlier one fails, so
# failures are collected and reported together.
set -uo pipefail

# Hooks don't inherit interactive zsh, which is where mise adds its tools.
mise_shims=$HOME/.local/share/mise/shims
[[ -d $mise_shims ]] && PATH=$PATH:$mise_shims

readonly MAX_OUTPUT_LINES=40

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

# Succeeds when the repo opts in to ruff.
ruff_configured() {
  local root
  find_up "$1" ruff.toml .ruff.toml >/dev/null && return 0
  root=$(find_up "$1" pyproject.toml) || return 1
  grep -q '^\[tool\.ruff' "$root/pyproject.toml"
}

markdownlint_configured() {
  find_up "$1" .markdownlint.jsonc .markdownlint.json .markdownlint.yaml \
    .markdownlint.yml .markdownlint.cjs .markdownlint.mjs \
    .markdownlint-cli2.jsonc .markdownlint-cli2.yaml \
    .markdownlint-cli2.cjs .markdownlint-cli2.mjs >/dev/null
}

report=

# Runs the command and adds its output to the report when it fails.
run_check() {
  local title=$1 output
  shift
  if ! output=$("$@" 2>&1); then
    # A mise shim for a tool that isn't active in this directory fails with this
    # message. That is a setup problem, not something Claude can fix in the code.
    [[ $output == *"mise ERROR"* ]] && return
    report+="--- $title"$'\n'"$(printf '%s\n' "$output" | head -n "$MAX_OUTPUT_LINES")"$'\n'
  fi
}

command -v jq >/dev/null || exit 0
input=$(cat)
# Claude is already fixing a failure from the previous Stop. Leave the edit list
# in place so the next turn verifies those fixes.
[[ $(jq -r '.stop_hook_active // false' <<<"$input") == true ]] && exit 0
session=$(jq -r '.session_id // empty' <<<"$input")
[[ $session =~ ^[A-Za-z0-9_-]+$ ]] || exit 0

edits_dir=${TMPDIR:-/tmp}/claude-edits
find "$edits_dir" -type f -mtime +1 -delete 2>/dev/null
list=$edits_dir/$session
[[ -s $list ]] || exit 0

files=()
while IFS= read -r path; do
  [[ -f $path ]] && files+=("$path")
done < <(sort -u "$list")
if ((${#files[@]} == 0)); then
  command rm -f "$list"
  exit 0
fi

go_files=() ts_files=() py_files=() sh_files=() bash_files=() zsh_files=() md_files=()
for path in "${files[@]}"; do
  case $path in
  *.go) go_files+=("$path") ;;
  *.ts | *.tsx | *.mts | *.cts) ts_files+=("$path") ;;
  *.py) ruff_configured "${path%/*}" && py_files+=("$path") ;;
  *.md | *.mdx) markdownlint_configured "${path%/*}" && md_files+=("$path") ;;
  *)
    case $(shell_kind "$path") in
    sh) sh_files+=("$path") ;;
    bash) bash_files+=("$path") ;;
    zsh) zsh_files+=("$path") ;;
    esac
    ;;
  esac
done

# go vet checks the whole package, so an existing finding in an untouched file of
# the same package is reported too.
if ((${#go_files[@]} > 0)) && command -v go >/dev/null; then
  go_dirs=$(for path in "${go_files[@]}"; do printf '%s\n' "${path%/*}"; done | sort -u)
  while IFS= read -r dir; do
    root=$(find_up "$dir" go.mod) || continue
    rel=${dir#"$root"}
    run_check "go vet .$rel" go -C "$root" vet ".$rel"
  done <<<"$go_dirs"
fi

# Best effort: the nearest tsconfig.json may exclude the edited file (for
# example vite.config.ts lives in tsconfig.node.json).
if ((${#ts_files[@]} > 0)); then
  ts_roots=$(for path in "${ts_files[@]}"; do find_up "${path%/*}" tsconfig.json; done | sort -u)
  while IFS= read -r root; do
    [[ -n $root ]] || continue
    bin_dir=$(find_up "$root" node_modules/.bin/tsc) || continue
    # A solution-style tsconfig only lists references, so `tsc -p` checks nothing.
    if grep -q '"references"' "$root/tsconfig.json" &&
      ! grep -q '"include"' "$root/tsconfig.json"; then
      continue
    fi
    patterns=()
    for path in "${ts_files[@]}"; do
      [[ $path == "$root"/* ]] && patterns+=("${path#"$root"/}(")
    done
    ((${#patterns[@]} > 0)) || continue
    output=$(cd "$root" && "$bin_dir/node_modules/.bin/tsc" --noEmit --pretty false -p . 2>&1)
    [[ $output == *"mise ERROR"* ]] && continue
    # tsc checks the whole project. Keep only errors whose line starts with an
    # edited file's path, so existing errors elsewhere don't block the turn.
    errors=$(awk -v list="$(printf '%s\n' "${patterns[@]}")" '
      BEGIN { n = split(list, p, "\n") }
      { for (i = 1; i <= n; i++) if (index($0, p[i]) == 1) { print; break } }
    ' <<<"$output")
    [[ -n $errors ]] &&
      report+="--- tsc ${root##*/}"$'\n'"$(printf '%s\n' "$errors" | head -n "$MAX_OUTPUT_LINES")"$'\n'
  done <<<"$ts_roots"
fi

((${#py_files[@]} > 0)) && command -v ruff >/dev/null &&
  run_check "ruff check" ruff check --quiet "${py_files[@]}"

# -s overrides the shebang, so each list is checked with its own dialect and
# files without a shebang don't fail with SC2148.
((${#sh_files[@]} > 0)) && command -v shellcheck >/dev/null &&
  run_check "shellcheck (sh)" shellcheck -S warning -s sh "${sh_files[@]}"
((${#bash_files[@]} > 0)) && command -v shellcheck >/dev/null &&
  run_check "shellcheck (bash)" shellcheck -S warning -s bash "${bash_files[@]}"

if ((${#zsh_files[@]} > 0)) && command -v zsh >/dev/null; then
  for path in "${zsh_files[@]}"; do
    run_check "zsh -n ${path##*/}" zsh -n "$path"
  done
fi

((${#md_files[@]} > 0)) && command -v markdownlint-cli2 >/dev/null &&
  run_check "markdownlint-cli2" markdownlint-cli2 "${md_files[@]}"

# Delete the list only now: if the hook timed out above, these edits are
# verified on the next turn instead of being lost.
command rm -f "$list"

if [[ -n $report ]]; then
  {
    printf 'verify-on-stop: fix these issues in files you edited:\n'
    printf '%s' "$report"
  } >&2
  exit 2
fi
exit 0
