#!/usr/bin/env bash
# Sync skills and global instructions into ~/.claude (Claude Code). Idempotent.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
dest="${CLAUDE_HOME:-$HOME/.claude}"
mkdir -p "$dest/skills"

# Global instructions: back up a real existing file once, then symlink.
src="$repo/global/CLAUDE.md"
if [[ -e "$dest/CLAUDE.md" && ! -L "$dest/CLAUDE.md" ]]; then
  mv "$dest/CLAUDE.md" "$dest/CLAUDE.md.bak"
  echo "backed up existing CLAUDE.md -> CLAUDE.md.bak"
fi
ln -sfn "$src" "$dest/CLAUDE.md"
echo "linked CLAUDE.md"

# Skills: symlink each skill dir.
for skill in "$repo"/skills/*/; do
  name="$(basename "$skill")"
  ln -sfn "${skill%/}" "$dest/skills/$name"
  echo "linked skill $name"
done

# Prune links to skills removed from the repo.
for link in "$dest"/skills/*; do
  [[ -L "$link" && "$(readlink "$link")" == "$repo/skills/"* && ! -e "$link" ]] || continue
  rm "$link"
  echo "removed stale skill $(basename "$link")"
done
