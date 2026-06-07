#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")" && pwd)"
DEST="${HOME}/.claude/skills/learn"
FORCE=false
[ "${1:-}" = "--force" ] && FORCE=true
if [ -e "$DEST" ] && [ "$(find "$DEST" -mindepth 1 -maxdepth 1 2>/dev/null | wc -l | tr -d ' ')" != "0" ] && [ "$FORCE" != true ]; then
  echo "Destination exists: $DEST (re-run with --force to replace)" >&2; exit 1
fi
rm -rf "$DEST"; mkdir -p "$DEST"
( cd "$ROOT" && tar --exclude .git -cf - . ) | ( cd "$DEST" && tar -xf - )
echo "Installed learn skill to $DEST"
