#!/usr/bin/env bash
set -euo pipefail

# Universal macOS/Linux installer for Glass Deck Studio across
# Claude Code, Google Antigravity / Gemini, OpenAI Codex, and Cursor.
#
# Usage:
#   ./scripts/install.sh
#   ./scripts/install.sh --target claude
#   ./scripts/install.sh --target all --scope project --project-dir /path/to/repo

TARGET="all"
SCOPE="user"
PROJECT_DIR="$(pwd)"

while [[ $# -gt 0 ]]; do
  case "$1" in
    --target)      TARGET="$2"; shift 2 ;;
    --scope)       SCOPE="$2"; shift 2 ;;
    --project-dir) PROJECT_DIR="$2"; shift 2 ;;
    -h|--help)
      echo "Usage: $0 [--target all|antigravity|claude|codex|cursor] [--scope user|project] [--project-dir DIR]"
      exit 0 ;;
    *) echo "Unknown option: $1"; exit 1 ;;
  esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

copy_skill() {
  local dest="$1"
  local label="$2"
  mkdir -p "$dest/references"
  cp -f "$REPO_ROOT/SKILL.md" "$dest/SKILL.md"
  cp -Rf "$REPO_ROOT/references/." "$dest/references/"
  echo "  [OK] $label -> $dest"
}

echo ""
echo "=== Glass Deck Studio Installer ($TARGET / $SCOPE) ==="

if [[ "$SCOPE" == "project" ]]; then
  BASE="$PROJECT_DIR"
  if [[ "$TARGET" == "all" || "$TARGET" == "antigravity" || "$TARGET" == "codex" ]]; then
    copy_skill "$BASE/.agents/skills/glass-deck-studio" "Antigravity / Codex / Open Agent Skill"
  fi
  if [[ "$TARGET" == "all" || "$TARGET" == "claude" ]]; then
    copy_skill "$BASE/.claude/skills/glass-deck-studio" "Claude Code Skill"
    mkdir -p "$BASE/.claude/agents"
    cp -f "$REPO_ROOT/adapters/claude-code/glass-deck-studio.md" "$BASE/.claude/agents/glass-deck-studio.md"
    echo "  [OK] Claude Code Agent -> $BASE/.claude/agents/glass-deck-studio.md"
  fi
  if [[ "$TARGET" == "all" || "$TARGET" == "cursor" ]]; then
    mkdir -p "$BASE/.cursor/rules"
    cp -f "$REPO_ROOT/adapters/cursor/glass-deck-studio.mdc" "$BASE/.cursor/rules/glass-deck-studio.mdc"
    echo "  [OK] Cursor Rule -> $BASE/.cursor/rules/glass-deck-studio.mdc"
  fi
else
  if [[ "$TARGET" == "all" || "$TARGET" == "antigravity" ]]; then
    copy_skill "$HOME/.gemini/config/skills/glass-deck-studio" "Antigravity / Gemini Global Skill"
  fi
  if [[ "$TARGET" == "all" || "$TARGET" == "codex" ]]; then
    copy_skill "$HOME/.agents/skills/glass-deck-studio" "OpenAI Codex / Universal .agents Skill"
  fi
  if [[ "$TARGET" == "all" || "$TARGET" == "claude" ]]; then
    copy_skill "$HOME/.claude/skills/glass-deck-studio" "Claude Code Global Skill"
    mkdir -p "$HOME/.claude/agents"
    cp -f "$REPO_ROOT/adapters/claude-code/glass-deck-studio.md" "$HOME/.claude/agents/glass-deck-studio.md"
    echo "  [OK] Claude Code Global Agent -> $HOME/.claude/agents/glass-deck-studio.md"
  fi
  if [[ "$TARGET" == "all" || "$TARGET" == "cursor" ]]; then
    echo "  [TIP] Cursor rules are project-scoped: run with --scope project inside your repo to install .cursor/rules/glass-deck-studio.mdc"
  fi
fi

echo ""
echo "Done! Try asking your AI agent: 'Use glass-deck-studio to build a presentation about ...'"
echo ""
