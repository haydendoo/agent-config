---
name: docs-layout
description: Where docs live in a repo. Use when creating or moving a doc, saving a plan, research or handoff, or changing behaviour that a spec in docs/specs/ describes.
---

# Docs layout

```
repo/
├── README.md              what it is and a short quick start
├── AGENTS.md              agent rules; CLAUDE.md imports it
├── GLOSSARY.md            domain terms
└── docs/
    ├── getting-started.md setup, config and environment variables, running it
    ├── architecture.md    how the system fits together today
    ├── adr/               0001-slug.md, why a hard decision was made
    ├── specs/             <slug>.md, how the code behaves, in full detail
    ├── guides/            how to deploy, migrate, debug and so on
    └── agents/
        ├── plans/         YYYY-MM-DD-slug.md, what to implement next and how
        ├── research/      YYYY-MM-DD-slug.md, findings with source links
        └── handoffs/      YYYY-MM-DD-slug.md, state of unfinished work
```

- A repo with its own docs layout keeps it.
- Create a file or folder only when you have something to put in it.
- **Current docs** (`README.md`, `getting-started.md`, `architecture.md`, `specs/`, `guides/`) match the code. Update them in the same commit as the code.
- **Specs** document existing code exhaustively: every parameter, default, behaviour, error and edge case.
- **Plans** cover future work. Save every plan you make, including plan mode plans, in `docs/agents/plans/`.
- **Research** you did online goes in `docs/agents/research/` with its date and source links.
- **Handoffs** are deleted once the work is finished.
- Commit `docs/agents/` unless `.gitignore` or the repo's `AGENTS.md` says otherwise.
