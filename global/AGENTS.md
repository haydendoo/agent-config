# Global rules

- A repo-level `AGENTS.md`/`CLAUDE.md` takes precedence over these rules where they conflict. Otherwise both apply.
- Commit regularly with git if the directory is a git repo.
- Use strict type checking when the language supports it. Never use `any` or any equivalent type that can be anything (`unknown` casts, `object`, untyped `dict`, etc.); type things properly.
- Prefer `pnpm` for JS/TS and `uv` for Python.
- Research online before answering anything non-trivial that you don't immediately know well.
- Keep changes minimal. No fancy extras; write more code only when it is truly beneficial.
- Follow the existing project structure and conventions. Never restructure unless the user asks.
- Ask the user for clarification before big changes or when the intent is unclear. Verify facts by reading or searching; when that fails, ask.
- `GLOSSARY.md` defines the project's domain terms. `docs/adr/` records hard-to-reverse, surprising decisions that were real trade-offs. Update them in the same change whenever a term is settled or such a decision is made (use `domain-modeling`).
