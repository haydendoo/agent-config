---
name: init-project
description: Set up a project's agent files: AGENTS.md, and CLAUDE.md importing it.
disable-model-invocation: true
---

# Init project

Set up the project's agent instructions. Read `writing-for-agents` first and follow it.

## 1. Explore

Read the repo: layout, manifests, scripts, CI config, existing docs, and any existing `AGENTS.md` or `CLAUDE.md`.

Done when you can state, from files you read, the project's purpose, its structure, and its non-obvious conventions. Ask the user about anything you can't find; never guess.

## 2. Write

- `AGENTS.md` is the source. Cache only what the agent can't find by looking: unwritten conventions, the reason behind a choice, gotchas. Leave commands and structure that config files or the directory layout already state to the environment.
- `CLAUDE.md` holds the single line `@AGENTS.md`.
- If either file exists, show the user the proposed edit and wait for approval; never overwrite.
- Load `docs-layout`. When the repo has real code to describe, write `docs/getting-started.md` and `docs/architecture.md`. Leave existing docs where they are.

Done when `AGENTS.md` and `CLAUDE.md` exist, any docs you wrote match the code, `AGENTS.md` is short, every line is something the agent could not learn from the repo alone, and the user has approved it.
