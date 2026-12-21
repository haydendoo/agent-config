---
name: new-feature
description: Plan and build a new feature.
disable-model-invocation: true
---

# New feature

Input: the **final state** the user wants, plus optional steps or decisions they already have in mind. If the final state is missing or vague, ask for it before anything else.

## 1. Explore

Read the codebase for where the feature lands: structure, conventions, existing dependencies, anything already solving part of it. Read `GLOSSARY.md` and relevant ADRs if they exist.

Done when you can name the files and modules the feature touches and the conventions it must follow.

## 2. Research

Search online for how others solve this. Prefer, in order: a library already in the project, a maintained library, a documented algorithm or pattern, custom code. Custom code needs a stated reason why nothing above fits.

For each of 2-3 candidates, record: name, link, maintenance (last release, activity), license, fit, and what it costs to adopt. Pick one and say why.

Save the findings as a research note, per `docs-layout`.

Done when every candidate has a source link, one is recommended and the note is saved.

## 3. Grill

Invoke the `grilling` skill. Put into the tree: the user's stated steps and decisions (settled unless research contradicts them, then raise it), the recommended approach with its alternatives, scope boundaries, and anything the exploration left ambiguous.

Done when `grilling` reports shared understanding and the user confirms.

## 4. Write the plan

Write the plan where `docs-layout` puts plans. Keep it to a page:

- **Goal**: the final state, in the user's terms.
- **Approach**: chosen library or method, with links.
- **Decisions**: each decision and why, including rejected alternatives worth remembering.
- **Steps**: ordered, small, each independently checkable.
- **Out of scope**: what this feature leaves alone.
- **Done when**: observable checks (commands, tests, behaviour) that prove the goal.

Done when every grilled decision appears in the file.

## 5. Implement

Follow the plan step by step. Make the smallest change that meets each step, in the project's existing structure. Commit after each step. If implementation forces a different decision, update the plan file first, and ask the user when the change affects the goal or scope.

Done when every "Done when" check passes. Show the evidence.
