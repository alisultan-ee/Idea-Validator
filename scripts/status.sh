#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Validation frameworks"
for tool in founder-skills validate-idea-skills; do
  dir="$ROOT/.tools/$tool"
  if [[ -d "$dir/.git" ]]; then
    commit="$(git -C "$dir" rev-parse --short HEAD)"
    branch="$(git -C "$dir" branch --show-current 2>/dev/null || true)"
    printf '  %-24s %s %s\n' "$tool" "$commit" "$branch"
  else
    printf '  %-24s not installed\n' "$tool"
  fi
done

echo
echo "Ideas"
"$ROOT/scripts/list-ideas.sh"
