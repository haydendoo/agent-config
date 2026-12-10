# agent-config

My personal AI agent config: reusable skills plus global instructions, kept in one repo and symlinked into the tools that use them.

- `skills/<name>/SKILL.md`: one directory per skill.
- `global/AGENTS.md`: global instructions for every agent in every project (`global/CLAUDE.md` is a symlink to it).

## Sync

```sh
./sync.sh
```

This installs everything via symlinks into Claude Code and Codex:

| Source | Claude Code | Codex |
|---|---|---|
| `global/` instructions | `~/.claude/CLAUDE.md` | `~/.codex/AGENTS.md` |
| `skills/<name>` | `~/.claude/skills/<name>` | `~/.agents/skills/<name>` |

- An existing real instructions file is backed up once to `<file>.bak`.
- Links to skills removed from the repo are pruned.
- Skills are written to work in both. User-invoked-only skills set `disable-model-invocation: true` (Claude Code) and ship an `agents/openai.yaml` (Codex).

Because these are symlinks, edits in the repo take effect immediately. Re-run `./sync.sh` only after adding or removing a skill. It is idempotent, and it never touches `~/.claude/skills/synced`. Set `CLAUDE_HOME`, `CODEX_HOME` or `AGENTS_HOME` to target different directories.
