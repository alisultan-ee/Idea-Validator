#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

printf '%-28s %-16s %-16s\n' "IDEA" "STAGE" "DESK VERDICT"
printf '%-28s %-16s %-16s\n' "----------------------------" "----------------" "----------------"

found=0
for dir in "$ROOT"/ideas/*/; do
  [[ -d "$dir" ]] || continue
  [[ "$(basename "$dir")" == "README.md" ]] && continue
  if [[ -f "$dir/IDEA.md" ]]; then
    found=1
    slug="$(basename "$dir")"
    stage="DRAFT"
    verdict="Not run"
    if [[ -f "$dir/STATUS.md" ]]; then
      stage="$(sed -n 's/^- Stage: //p' "$dir/STATUS.md" | head -n1)"
      verdict="$(sed -n 's/^- Desk verdict: //p' "$dir/STATUS.md" | head -n1)"
      stage="${stage:-Unknown}"
      verdict="${verdict:-Unknown}"
    fi
    printf '%-28s %-16s %-16s\n' "$slug" "$stage" "$verdict"
  fi
done

if [[ $found -eq 0 ]]; then
  echo "No ideas yet. Run: make new"
fi
