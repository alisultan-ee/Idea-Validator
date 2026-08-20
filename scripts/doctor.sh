#!/usr/bin/env bash
set -u

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
fail=0

check_cmd() {
  local cmd="$1"
  local required="$2"
  if command -v "$cmd" >/dev/null 2>&1; then
    printf 'OK   %-12s %s\n' "$cmd" "$(command -v "$cmd")"
  else
    if [[ "$required" == "yes" ]]; then
      printf 'MISS %-12s required\n' "$cmd"
      fail=1
    else
      printf '---- %-12s optional\n' "$cmd"
    fi
  fi
}

echo "Local commands"
check_cmd git yes
check_cmd make yes
check_cmd code no
check_cmd codex no
check_cmd wl-copy no
check_cmd xclip no
check_cmd xsel no

echo
printf 'Workspace files\n'
for file in Makefile AGENTS.md README.md; do
  if [[ -f "$ROOT/$file" ]]; then
    printf 'OK   %s\n' "$file"
  else
    printf 'MISS %s\n' "$file"
    fail=1
  fi
done

echo
printf 'Validation frameworks\n'
for tool in founder-skills validate-idea-skills; do
  if [[ -d "$ROOT/.tools/$tool/.git" ]]; then
    printf 'OK   %s\n' "$tool"
  else
    printf 'MISS %s  (run make setup)\n' "$tool"
    fail=1
  fi
done

if [[ $fail -ne 0 ]]; then
  echo
  echo "One or more required items are missing."
  exit 1
fi

echo
echo "Workspace is ready."
