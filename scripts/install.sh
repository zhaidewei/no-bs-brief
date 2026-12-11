#!/usr/bin/env bash
set -euo pipefail

usage() {
  echo "Usage: ./scripts/install.sh codex|claude|both" >&2
  exit "${1:-2}"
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
  -h|--help) usage 0 ;;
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

# Remove a half-copied staging directory if anything fails.
staging=""
trap '[[ -n "${staging}" && -d "${staging}" ]] && rm -rf "${staging}"' EXIT

for root in "${roots[@]}"; do
  mkdir -p "${root}"
  for skill in "${skills[@]}"; do
    staging="$(mktemp -d "${root}/.${skill}.install.XXXXXX")"
    chmod 755 "${staging}"
    cp -R "${repo_root}/skills/${skill}/." "${staging}/"
    mv "${staging}" "${root}/${skill}"
    staging=""
    echo "Installed ${skill} -> ${root}/${skill}"
  done
done
