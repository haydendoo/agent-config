#!/usr/bin/env bash
# Sync skills and global instructions into Claude Code (~/.claude) and Codex (~/.codex, ~/.agents). Idempotent.
set -euo pipefail

repo="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
claude_home="${CLAUDE_HOME:-$HOME/.claude}"
codex_home="${CODEX_HOME:-$HOME/.codex}"
agents_home="${AGENTS_HOME:-$HOME/.agents}"

# link_instructions SRC DEST: back up a real existing DEST once, then symlink it to SRC.
link_instructions() {
  local src="$1" dest="$2"
  mkdir -p "$(dirname "$dest")"
  if [[ -e "$dest" && ! -L "$dest" ]]; then
    mv "$dest" "$dest.bak"
    echo "backed up $dest to $dest.bak"
  fi
  ln -sfn "$src" "$dest"
  echo "linked $dest"
}

# link_skills DIR: symlink each skill dir into DIR, then prune links to skills removed from the repo.
link_skills() {
  local dest="$1" skill link
  mkdir -p "$dest"
  for skill in "$repo"/skills/*/; do
    ln -sfn "${skill%/}" "$dest/$(basename "$skill")"
    echo "linked skill $(basename "$skill") in $dest"
  done
  for link in "$dest"/*; do
    [[ -L "$link" && "$(readlink "$link")" == "$repo/skills/"* && ! -e "$link" ]] || continue
    rm "$link"
    echo "removed stale skill $(basename "$link") from $dest"
  done
}

# Claude Code
link_instructions "$repo/global/CLAUDE.md" "$claude_home/CLAUDE.md"
link_skills "$claude_home/skills"

# Codex: global instructions in its home dir, user skills in ~/.agents/skills.
link_instructions "$repo/global/AGENTS.md" "$codex_home/AGENTS.md"
link_skills "$agents_home/skills"
