#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
type="${1:-}"
name="${2:-}"
out="$ROOT/.validator/current-prompt.md"
mkdir -p "$ROOT/.validator"

need_idea() {
  if [[ -z "$name" ]]; then
    read -r -p "Idea slug: " name
  fi
  if [[ ! -f "$ROOT/ideas/$name/IDEA.md" ]]; then
    echo "ERROR: ideas/$name/IDEA.md does not exist." >&2
    exit 1
  fi
}

case "$type" in
  validate)
    need_idea
    template="$ROOT/prompts/validate.md"
    idea_dir="ideas/$name"
    idea_path="$idea_dir/IDEA.md"
    sed -e "s|{{IDEA_DIR}}|$idea_dir|g" -e "s|{{IDEA_PATH}}|$idea_path|g" "$template" > "$out"
    ;;
  experiments)
    need_idea
    if [[ ! -f "$ROOT/ideas/$name/VALIDATION.md" ]]; then
      echo "WARNING: ideas/$name/VALIDATION.md does not exist yet." >&2
    fi
    template="$ROOT/prompts/experiments.md"
    idea_dir="ideas/$name"
    idea_path="$idea_dir/IDEA.md"
    sed -e "s|{{IDEA_DIR}}|$idea_dir|g" -e "s|{{IDEA_PATH}}|$idea_path|g" "$template" > "$out"
    ;;
  compare)
    cp "$ROOT/prompts/compare.md" "$out"
    ;;
  discover)
    cp "$ROOT/prompts/discover.md" "$out"
    ;;
  *)
    echo "Usage: $0 {validate|experiments|compare|discover} [idea-slug]" >&2
    exit 1
    ;;
esac

copy_method=""
if command -v wl-copy >/dev/null 2>&1; then
  wl-copy < "$out" && copy_method="wl-copy"
elif command -v xclip >/dev/null 2>&1; then
  xclip -selection clipboard < "$out" && copy_method="xclip"
elif command -v xsel >/dev/null 2>&1; then
  xsel --clipboard --input < "$out" && copy_method="xsel"
fi

printf '\nCodex task prepared: .validator/current-prompt.md\n'
if [[ -n "$copy_method" ]]; then
  printf 'Copied to clipboard via %s. Paste it into Codex in VS Code.\n' "$copy_method"
else
  printf 'Open the file and paste its contents into Codex in VS Code.\n'
fi
printf 'Run Codex from the repository root so it can read AGENTS.md and .tools/.\n\n'

if command -v code >/dev/null 2>&1; then
  code "$out" >/dev/null 2>&1 || true
fi
