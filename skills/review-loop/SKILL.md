---
name: review-loop
description: Two read-only reviews of a repo, black box (docs only, then run it) and white box (all code), ending in a REVIEW.md a fresh agent can fix from.
disable-model-invocation: true
---

# Review loop

Review only. Change no code, config, or docs. The single file you write is the report. Done when `git status` shows nothing new except the report.

Run the black box review first, before opening any code, so code knowledge cannot leak into it. A fresh-context subagent keeps the slate cleanest.

## 1. Black box review: are the docs accurate?

**Skip** when the repo has no docs, or too few to run the project from (for example a README with no install or usage). Record the skip and the reason in the report.

Know nothing about the project except what the docs say. Read only docs (README, `docs/`, guides, examples, `--help` output). Open no source files. Then use the project exactly as the docs instruct: install, configure, run, and try every documented command, flag, and example. Work in a scratch copy or temp directory so tracked files stay untouched.

Log a finding for each of these:
- a documented step, command, or example that fails or behaves differently
- a missing prerequisite or step you had to guess
- a claim you cannot confirm or that is ambiguous
- a broken link or stale reference

Each finding records the doc location (`file:line`), the command you ran, expected versus actual output. Error messages and stack traces count as observed behaviour.

Done when every documented command and example has been run, or marked unrunnable with the reason.

## 2. White box review: what is wrong or improvable?

Read everything: docs and all code. Look for:

- **Bugs**: logic errors, unhandled cases, races, wrong assumptions
- **Security**: injection, secrets, unsafe input handling, permissions, vulnerable dependencies
- **Performance**: wasteful loops, N+1 queries, blocking calls, memory growth
- **Quality**: duplication, dead code, missing tests, weak types, unclear structure
- **Improvements**: simpler designs, an existing library replacing hand-rolled code
- **Docs vs code drift** you notice along the way

Reproduce a finding when that is cheap (a failing command or test). Otherwise mark confidence as low, medium, or high.

Done when every directory has been read or marked out of scope (generated, vendored), and each out-of-scope item is listed in the report.

## Cost of each finding

Estimate what the fix takes, so the user can prioritise:

- **Effort**: XS (under 15 min), S (under 1 h), M (half a day), L (a day or more)
- **Size**: roughly how many lines added or changed, in how many files
- **Risk**: what could break, and whether a migration or behaviour change is involved

## 3. Write the report

Write `REVIEW.md` in the repo root. A new agent that is told only "read REVIEW.md and fix the issues" must be able to act on it with no other context, so make each issue self-contained. Use this structure:

````md
# Review: <project>

## Instructions for the fixing agent
Fix issues in the order listed. Make the smallest change that resolves each one and keep the existing project structure. Commit once per issue. Run the issue's **Verify** step, then tick its box. Issues marked **Needs decision** take the recommended option unless told otherwise.

## Project context
<what it is, how to install/build/run/test, key conventions. 5-10 lines.>

## Summary
| ID | Title | Type | Severity | Effort | Size |
|----|-------|------|----------|--------|------|

## Black box review
<Skipped: reason. Or: a one-paragraph verdict, then its findings below.>

## Issues
### [ ] R1: <title>
- **Type / Severity**: bug | security | perf | quality | docs | improvement, critical | high | medium | low
- **Where**: `path/file.ext:line`
- **Problem**: what is wrong and why it matters, with evidence (command and output, or code reference).
- **Fix**: the concrete change.
- **Cost**: effort, size, risk.
- **Verify**: the command or check that proves it is fixed.
- **Needs decision** (only when applicable): options, and the recommended one.

## Out of scope
<paths not reviewed, with why>
````

Order issues by severity, then by lowest cost first. Keep each issue to a few lines. Skip trivia, and state facts plainly.

Done when the summary table lists every issue and each issue has all its fields. Tell the user the report path and the count by severity.
