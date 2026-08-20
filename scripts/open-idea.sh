#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
name="${1:-}"

if [[ -z "$name" ]]; then
  read -r -p "Idea slug: " name
fi

dir="$ROOT/ideas/$name"
if [[ ! -d "$dir" ]]; then
  echo "ERROR: idea '$name' does not exist." >&2
  exit 1
fi

if command -v code >/dev/null 2>&1; then
  code "$dir"
else
  echo "$dir"
fi
