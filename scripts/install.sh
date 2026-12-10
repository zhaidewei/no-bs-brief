#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: ./scripts/install.sh codex|claude|both" >&2
  exit 2
}

[[ $# -eq 1 ]] || usage

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
skills=(no-bs-brief unspool)
codex_root="${CODEX_HOME:-${HOME}/.codex}/skills"
claude_root="${HOME}/.claude/skills"

case "$1" in
  codex) roots=("${codex_root}") ;;
  claude) roots=("${claude_root}") ;;
  both) roots=("${codex_root}" "${claude_root}") ;;
  *) usage ;;
esac

# Check every destination first, so nothing is installed if any one exists.
conflict=0
for root in "${roots[@]}"; do
  for skill in "${skills[@]}"; do
    if [[ -e "${root}/${skill}" || -L "${root}/${skill}" ]]; then
      echo "Existing installation: ${root}/${skill}" >&2
      conflict=1
    fi
  done
done
if [[ "${conflict}" -ne 0 ]]; then
  echo "No files were installed. Move or remove the existing installation, then run again." >&2
  exit 1
fi

for root in "${roots[@]}"; do
  mkdir -p "${root}"
  for skill in "${skills[@]}"; do
    staging="$(mktemp -d "${root}/.${skill}.install.XXXXXX")"
    cp -R "${repo_root}/skills/${skill}/." "${staging}/"
    mv "${staging}" "${root}/${skill}"
    echo "Installed ${skill} -> ${root}/${skill}"
  done
done
