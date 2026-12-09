#!/usr/bin/env bash
# Install x-engage for any agent that reads Agent Skills (SKILL.md folders).
#
#   ./install.sh                  # ~/.agents/skills and ~/.claude/skills
#   ./install.sh --target agents  # Codex, Gemini CLI, Copilot, Cursor, Grok Build, OpenCode
#   ./install.sh --target claude  # Claude Code
#   ./install.sh --target DIR     # any other skills folder
#   ./install.sh --uninstall      # remove what this script installed
#   ./install.sh --force          # also replace an x-engage folder it didn't install
#
# It only replaces a folder it installed before (marked with .x-engage-install),
# so a skill of yours with the same name is left alone unless you pass --force.

set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SRC="$HERE/skills/x-engage"
MARK=".x-engage-install"
TARGET="all"
UNINSTALL=0
FORCE=0

while [ $# -gt 0 ]; do
  case "$1" in
    --target) TARGET="${2:?--target needs a value}"; shift 2 ;;
    --target=*) TARGET="${1#*=}"; shift ;;
    --uninstall) UNINSTALL=1; shift ;;
    --force) FORCE=1; shift ;;
    -h|--help) sed -n '2,12p' "$0"; exit 0 ;;
    *) echo "unknown option: $1" >&2; exit 2 ;;
  esac
done

case "$TARGET" in
  all)    DIRS=("$HOME/.agents/skills" "$HOME/.claude/skills") ;;
  agents) DIRS=("$HOME/.agents/skills") ;;
  claude) DIRS=("$HOME/.claude/skills") ;;
  *)      DIRS=("$TARGET") ;;
esac

for dir in "${DIRS[@]}"; do
  dest="$dir/x-engage"
  if [ "$UNINSTALL" -eq 1 ]; then
    if [ -f "$dest/$MARK" ]; then rm -rf "$dest"; echo "removed   $dest"; fi
    continue
  fi
  if [ -e "$dest" ] && [ ! -f "$dest/$MARK" ] && [ "$FORCE" -ne 1 ]; then
    echo "skipped   $dest (not installed by this script; use --force to replace)"
    continue
  fi
  mkdir -p "$dir"
  rm -rf "$dest"
  cp -R "$SRC" "$dest"
  touch "$dest/$MARK"
  echo "installed $dest"
done

if [ "$UNINSTALL" -eq 0 ]; then
  echo "Done. Open a new chat in your agent, then type: /x-engage @yourhandle"
fi
