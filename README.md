# agent-config

My personal AI agent config: reusable skills plus global instructions, kept in one repo and symlinked into the tools that use them.

- `skills/<name>/SKILL.md`: one directory per skill.
- `global/AGENTS.md`: global instructions for every agent in every project (`global/CLAUDE.md` is a symlink to it).

## Sync

```sh
./sync.sh
```

This installs everything into `~/.claude` (Claude Code) via symlinks:

- `global/CLAUDE.md` is linked to `~/.claude/CLAUDE.md`. An existing real file is backed up once to `CLAUDE.md.bak`.
- Each `skills/<name>` is linked to `~/.claude/skills/<name>`.
- Links to skills removed from the repo are pruned.

Because these are symlinks, edits in the repo take effect immediately. Re-run `./sync.sh` only after adding or removing a skill. It is idempotent, and it never touches `~/.claude/skills/synced`. Set `CLAUDE_HOME` to target a different directory.
