# agent-config

My personal agent config: skills plus global instructions, synced to the machine with `sync.sh`.

## Layout

- `skills/<name>/SKILL.md`: one dir per skill. Optional siblings: `scripts/`, `references/`, extra `*.md`.
- `global/AGENTS.md`: instructions for every agent in every project. `global/CLAUDE.md` is a symlink to it.
- `AGENTS.md` / `CLAUDE.md` (this dir): instructions for working on this repo only. `CLAUDE.md` just imports this file.
- `sync.sh`: installs everything into `~/.claude` (Claude Code) via symlinks.

## Adding a skill

1. Read `skills/writing-for-agents/SKILL.md` first, then follow it.
2. Create `skills/<kebab-name>/SKILL.md` with frontmatter `name` (matches the dir) and `description` (what it does and when to trigger). Add `disable-model-invocation: true` for user-invoked-only skills.
3. Match the structure of the existing skills. Keep it short.
4. Run `./sync.sh`, then commit.

## Rules

- Keep `global/AGENTS.md` short. Every line there costs context in every session.
- Never edit `~/.claude` by hand; change the repo and re-run `./sync.sh`.
- `sync.sh` must stay idempotent and must not touch `~/.claude/skills/synced` (managed by Claude).
