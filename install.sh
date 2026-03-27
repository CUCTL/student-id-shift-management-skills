#!/usr/bin/env bash
set -euo pipefail

MODE="symlink"
FORCE="false"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --copy)
      MODE="copy"
      shift
      ;;
    --force)
      FORCE="true"
      shift
      ;;
    *)
      echo "Unknown argument: $1" >&2
      echo "Usage: ./install.sh [--copy] [--force]" >&2
      exit 1
      ;;
  esac
done

REPO_ROOT="$(cd "$(dirname "$0")" && pwd)"
SKILLS_ROOT="$REPO_ROOT/skills"
CODEX_SKILLS_DIR="${HOME}/.codex/skills"

mkdir -p "$CODEX_SKILLS_DIR"

for skill_dir in "$SKILLS_ROOT"/*; do
  [[ -d "$skill_dir" ]] || continue
  skill_name="$(basename "$skill_dir")"
  target="$CODEX_SKILLS_DIR/$skill_name"

  if [[ -e "$target" || -L "$target" ]]; then
    if [[ "$FORCE" != "true" ]]; then
      echo "Skipping $skill_name because $target already exists. Use --force to replace it."
      continue
    fi
    rm -rf "$target"
  fi

  if [[ "$MODE" == "copy" ]]; then
    cp -R "$skill_dir" "$target"
    echo "Copied $skill_name to $target"
  else
    ln -s "$skill_dir" "$target"
    echo "Linked $skill_name to $target"
  fi
done
