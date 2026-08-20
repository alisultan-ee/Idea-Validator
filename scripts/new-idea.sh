#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
name="${1:-}"
title="${2:-}"

if [[ -z "$name" ]]; then
  read -r -p "Idea slug (e.g. parkeerwijzer): " name
fi

if [[ -z "$name" ]]; then
  echo "ERROR: idea slug cannot be empty." >&2
  exit 1
fi

# Normalize to a filesystem/repo-friendly slug.
slug="$(printf '%s' "$name" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')"
if [[ -z "$slug" ]]; then
  echo "ERROR: could not derive a valid slug." >&2
  exit 1
fi

if [[ -z "$title" ]]; then
  read -r -p "Display title [${name}]: " title
  title="${title:-$name}"
fi

dir="$ROOT/ideas/$slug"
if [[ -e "$dir" ]]; then
  echo "ERROR: $dir already exists." >&2
  exit 1
fi

mkdir -p "$dir"/{evidence,research,experiments,outputs}

date_now="$(date +%F)"
sed -e "s/{{TITLE}}/$(printf '%s' "$title" | sed 's/[&/]/\\&/g')/g" \
    "$ROOT/templates/IDEA.md" > "$dir/IDEA.md"
sed -e "s/{{DATE}}/$date_now/g" \
    "$ROOT/templates/STATUS.md" > "$dir/STATUS.md"

for sub in evidence research experiments outputs; do
  : > "$dir/$sub/.gitkeep"
done

printf '\nCreated: ideas/%s/\n' "$slug"
printf 'Edit:    ideas/%s/IDEA.md\n' "$slug"
printf 'Then:    make validate NAME=%s\n\n' "$slug"

if command -v code >/dev/null 2>&1; then
  code "$dir/IDEA.md" >/dev/null 2>&1 || true
fi
