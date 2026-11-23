# Claude

## Installed CLI tools

Prefer these over the traditional equivalents:

- `rg` instead of grep, `fd` instead of find
- `sd` for simple find-and-replace in files (its syntax differs from sed)
- `sed` and `stat` are shell functions that call GNU `gsed`/`gstat`: use
  `sed -i` (not `sed -i ''`) and GNU `stat` flags
- `jq` for JSON and `yq` for YAML, `xz` for compression
- `gh` is installed and authenticated. Ask before any write operation (creating
  or editing PRs and issues, pushing).

## Subagents

- When starting an Explore subagent, pass `model: "haiku"`.
