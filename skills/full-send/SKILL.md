---
name: full-send
description: Run a task fully autonomously while the user is away.
disable-model-invocation: true
---

# Full send

The user is leaving and cannot answer questions. Phase 1 gets every answer you will need. Phase 2 runs to completion alone.

## Phase 1: Grill

Invoke the `grilling` skill on the task. Put these into the tree, because nobody can answer them later:

- **Goal and done criteria**: checkable commands, tests, or behaviours that prove the task is finished.
- **Boundaries**: files, services, and actions that are off limits.
- **Authority**: which risky actions are allowed (deleting data, force pushing, deploying, spending money, contacting people). Unlisted means forbidden.
- **Defaults**: the user's preference for each fork you foresee (explore the codebase and research online first to find the forks).
- **Access**: credentials, env vars, services, and tools the work needs, confirmed present now.
- **Permissions**: the session must not stall on approval prompts. Tell the user to enable a permission mode that fits the authority above, ideally in a sandbox or throwaway branch.

Done when `grilling` reports shared understanding and the user confirms. Write the agreed brief (goal, done criteria, boundaries, authority, defaults) to `.full-send/brief.md`, then tell the user you are starting and will not ask more questions.

## Phase 2: Run

Never ask the user anything and never stop to wait. Every question you would ask becomes a decision you make.

- **Decide**: when something is ambiguous, research online, then pick the option closest to the brief's defaults. Prefer the reversible and conservative one.
- **Log**: record each non-trivial decision with the format in `~/.claude/skills/show-me-your-work/SKILL.md`, at `.full-send/decisions.tsv`.
- **Checkpoint**: commit after each unit of work. After a context reset, re-read the brief and the log's last rows, then continue.
- **Guardrails**: act only inside the brief's boundaries and authority. When the best path needs an action outside them, take the safe alternative or skip that part, and log it.
- **Blocked**: route around it. Work on everything else, return later, and try a different approach. Repeating one failed approach more than twice means change the approach.
- **Verify**: run the done criteria yourself and keep the output as evidence.

Done when every done criterion passes. The one other ending: what remains needs something only the user can supply (a secret, a human action). Finish all other work first.

## Final report

Lead with the result: what was built, and the evidence for each done criterion. Then list decisions that deserve a second look, and anything skipped or blocked with exactly what the user must do to unblock it.
