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
- Use the `unslop` skill whenever you write or edit documentation, Markdown files or other prose.
- Read every value that can differ between environments (domains, URLs, ports, credentials, feature flags) from config such as environment variables. Switching environment or domain must need no code change.
- Use `docs-layout` when creating or moving a doc, saving a plan, research or handoff, or changing behaviour that a spec in `docs/specs/` describes.
- Recommended for every project, though not required: a linter, a formatter, tests (unit, integration, end-to-end) and GitHub Actions CI. CI checks formatting, lints, tests, and builds and starts the project the way it really runs (for example `pnpm build`, `cmake --build`, `uv run`, `docker compose up --build`).
- Add Dependabot only when the user asks for it. Then cover at least `github-actions` and the package manager the project uses (`uv` for uv, `npm` for pnpm), and suggest any other ecosystem you find, such as Docker.

## Comments

Default to no comment. When in doubt, leave it out. A comment is allowed only if it is one of these:

- A legal or license header.
- A formatter, linter or type checker directive (`// prettier-ignore`, `// eslint-disable-next-line`, `# noqa: XXXX`).
- A docstring or JSDoc, including public API documentation.
- An external reference (RFC, issue, spec).
- An external constraint: third-party or vendor behaviour that the code alone does not show.
- An explanation of code that stays hard to follow on its own, usually an algorithm.
- Something maintenance truly depends on.

Every other comment is banned, including:

- Narrating what the code does or repeating what it already says.
- Describing temporary workarounds or justifying poor code. This is strictly banned.
- Banners and decorations.
- Explaining internal behaviour that a refactor would make clear. Refactor instead.
