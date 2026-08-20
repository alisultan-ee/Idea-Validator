#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TOOLS="$ROOT/.tools"
UPDATE_ONLY="${1:-}"

mkdir -p "$TOOLS"

clone_or_update() {
  local name="$1"
  local url="$2"
  local dest="$TOOLS/$name"

  if [[ -d "$dest/.git" ]]; then
    echo "Updating $name..."
    git -C "$dest" pull --ff-only
  else
    if [[ "$UPDATE_ONLY" == "--update" ]]; then
      echo "$name is not installed; cloning it..."
    else
      echo "Installing $name..."
    fi
    git clone --depth 1 "$url" "$dest"
  fi
}

if ! command -v git >/dev/null 2>&1; then
  echo "ERROR: git is required." >&2
  exit 1
fi

clone_or_update "founder-skills" "https://github.com/SanketSapkal/founder-skills.git"
clone_or_update "validate-idea-skills" "https://github.com/elcodabra/validate-idea-skills.git"

printf '\nInstalled validation frameworks.\n'
printf 'Run: make doctor\n'
printf 'Then: make new\n'
