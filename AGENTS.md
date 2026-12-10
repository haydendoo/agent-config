# agent-config

My personal agent config: skills plus global instructions, synced to the machine with `sync.sh`.

## Layout

- `skills/<name>/SKILL.md`: one dir per skill. Optional siblings: `scripts/`, `references/`, `agents/openai.yaml` (Codex invocation policy), extra `*.md`.
- `global/AGENTS.md`: instructions for every agent in every project. `global/CLAUDE.md` is a symlink to it.
- `AGENTS.md` / `CLAUDE.md` (this dir): instructions for working on this repo only. `CLAUDE.md` just imports this file.
- `sync.sh`: installs everything into Claude Code (`~/.claude`) and Codex (`~/.codex/AGENTS.md`, `~/.agents/skills`) via symlinks.

## Adding a skill

1. Read `skills/writing-for-agents/SKILL.md` first, then follow it.
2. Create `skills/<kebab-name>/SKILL.md` with frontmatter `name` (matches the dir) and `description` (what it does and when to trigger). For user-invoked-only skills add `disable-model-invocation: true` (Claude Code) and `agents/openai.yaml` with `policy: {allow_implicit_invocation: false}` (Codex).
3. Match the structure of the existing skills. Keep it short.
4. Run `./sync.sh`, then commit.

## Rules

- Keep `global/AGENTS.md` short. Every line there costs context in every session.
- Never edit `~/.claude`, `~/.codex/AGENTS.md` or `~/.agents/skills` by hand; change the repo and re-run `./sync.sh`.
- Skills and instructions must work in both Claude Code and Codex: no harness-specific tool names or paths.
- `sync.sh` must stay idempotent and must not touch `~/.claude/skills/synced` (managed by Claude).
