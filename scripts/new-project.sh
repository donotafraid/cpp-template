#!/usr/bin/env bash
# Usage: scripts/new-project.sh <name> [destination]
set -euo pipefail
name="${1:-}"
dest="${2:-$PWD/$name}"
template="${CPP_TEMPLATE:-$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)}"
[[ "$name" =~ ^[a-z][a-z0-9_]*$ ]] || {
  echo "usage: $0 <snake_case_name> [destination]" >&2; exit 2; }
[[ -d "$template/.git" ]] || { echo "error: not a git repo: $template" >&2; exit 2; }
[[ -e "$dest" ]] && { echo "error: destination exists: $dest" >&2; exit 2; }
case "$dest" in "$template"/*) echo "error: destination inside template" >&2; exit 2 ;; esac

mkdir -p "$dest"
git -C "$template" archive --format=tar HEAD | tar -xf - -C "$dest"
"$dest/scripts/init.sh" "$name"
git -C "$dest" init -q
git -C "$dest" add -A
git -C "$dest" -c user.name="${GIT_AUTHOR_NAME:-project-template}" \
  -c user.email="${GIT_AUTHOR_EMAIL:-project-template@example.com}" \
  commit -qm "chore: initialize ${name}"
echo "Created ${dest}"
