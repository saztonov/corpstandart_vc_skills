#!/usr/bin/env bash
set -euo pipefail

SCOPE="user"
TARGET="both"
MODE="copy"
PROJECT_ROOT="$(pwd)"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --scope) SCOPE="$2"; shift 2 ;;
    --target) TARGET="$2"; shift 2 ;;
    --mode) MODE="$2"; shift 2 ;;
    --project-root) PROJECT_ROOT="$2"; shift 2 ;;
    *) echo "Unknown arg: $1"; exit 1 ;;
  esac
done

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SOURCE="$REPO_ROOT/dist/skills"

install_skills() {
  local dest="$1"
  mkdir -p "$dest"
  for d in "$SOURCE"/*; do
    [ -d "$d" ] || continue
    local name
    name="$(basename "$d")"
    rm -rf "$dest/$name"
    if [[ "$MODE" == "symlink" ]]; then
      ln -s "$d" "$dest/$name"
    else
      cp -R "$d" "$dest/$name"
    fi
  done
  echo "Installed skills to $dest"
}

if [[ "$SCOPE" == "user" ]]; then
  if [[ "$TARGET" == "claude" || "$TARGET" == "both" ]]; then
    install_skills "$HOME/.claude/skills"
  fi
  if [[ "$TARGET" == "codex" || "$TARGET" == "both" ]]; then
    install_skills "$HOME/.agents/skills"
    mkdir -p "$HOME/.codex"
    if [[ ! -f "$HOME/.codex/AGENTS.md" ]]; then
      cp "$REPO_ROOT/AGENTS.md" "$HOME/.codex/AGENTS.md"
      echo "Created $HOME/.codex/AGENTS.md"
    fi
  fi
else
  if [[ "$TARGET" == "claude" || "$TARGET" == "both" ]]; then
    install_skills "$PROJECT_ROOT/.claude/skills"
    if [[ ! -f "$PROJECT_ROOT/CLAUDE.md" ]]; then
      cp "$REPO_ROOT/CLAUDE.md" "$PROJECT_ROOT/CLAUDE.md"
      echo "Created $PROJECT_ROOT/CLAUDE.md"
    else
      echo "CLAUDE.md already exists; review and merge corporate guidance manually."
    fi
  fi
  if [[ "$TARGET" == "codex" || "$TARGET" == "both" ]]; then
    install_skills "$PROJECT_ROOT/.agents/skills"
    if [[ ! -f "$PROJECT_ROOT/AGENTS.md" ]]; then
      cp "$REPO_ROOT/AGENTS.md" "$PROJECT_ROOT/AGENTS.md"
      echo "Created $PROJECT_ROOT/AGENTS.md"
    else
      echo "AGENTS.md already exists; review and merge corporate guidance manually."
    fi
  fi
fi
