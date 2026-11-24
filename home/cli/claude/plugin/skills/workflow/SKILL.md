---
name: workflow
description: The user's step order per kind of work (small change, bug, small or medium feature with superpowers, big feature with egm and superpowers, PR review), with the exact command for each step. Use when deciding which step or skill comes next, whether a step needs a fresh session, or where a piece of work stands.
---

# Workflow

Every step that writes or builds is an explicit command: `brainstorming`,
`writing-plans`, `subagent-driven-development` and `executing-plans` start
only by slash command. The checking skills fire on their own:
`verification-before-completion` before any "done", `receiving-code-review`
when review findings come in, `systematic-debugging` on a bug met mid-work. A
skill that offers the next one gets a no: I start the next step, in a fresh
session where it says so.

## Which case

- The solution is clear: small change.
- Something is broken: bug.
- I know what I want, not exactly how: small or medium feature.
- Expensive to undo (architecture, a format, a security boundary): big feature.

## Small change

1. Say what you want, no skill. `brainstorming` stays out of it; if it starts
   asking anyway: "just do it".

## Bug

1. `/superpowers:systematic-debugging <symptom, error message>`: reproduce,
   root cause, a failing test, the fix, commit. After three failed fixes it
   stops and asks.
2. Fresh session: `/code-review`. Findings go back into the bug session.

## Small or medium feature

1. `/superpowers:brainstorming <what I want, plus what I already know>`.
   Writes a short design to `.superpowers/specs/`, I approve it.
2. Fresh session: `/superpowers:writing-plans .superpowers/specs/<spec>.md`.
   Writes the plan to `.superpowers/plans/`, I approve it.
3. Fresh session:
   `/superpowers:subagent-driven-development .superpowers/plans/<plan>.md`.
   Task by task on its own branch, implementer plus reviewer per task.
4. At the finishing menu: 3, keep the branch.
5. Fresh session: `/code-review <branch>`. Findings go back into the build
   session.
6. In the build session: `/superpowers:finishing-a-development-branch`, 1,
   merge locally. Then clear `.superpowers/`.

## Big feature

1. `/egm:egm-brainstorm <idea>` writes a brief.
2. `/egm:egm-draft` turns it into a design doc.
3. Fresh session: `/egm:egm-review .egm/<doc>.md`, resolve with
   `/egm:egm-resolve` in the draft session. What isn't taken is an accepted
   trade-off.
4. Fresh session: `/superpowers:writing-plans .egm/<doc>.md`. The plan goes to
   `.superpowers/plans/`, its `Spec:` points at the egm doc. I approve it.
5. Fresh session:
   `/superpowers:subagent-driven-development .superpowers/plans/<plan>.md`.
   A build far off the doc means fix the doc first.
6. At the finishing menu: 3, keep the branch.
7. Fresh session: `/code-review <branch>`.
8. Fresh session: `/egm:egm-drift-report .egm/<doc>.md`.
9. In the build session: `/superpowers:finishing-a-development-branch`, 1,
   merge locally. Then clear `.egm/` and `.superpowers/`.

A plan that already stands skips to the build step.

## PR review

1. Read the description and linked issue.
2. `gh pr checkout <pr>`, run the tests.
3. Fresh session: `/code-review <pr>`, plus `/egm:egm-drift-report <doc>` if a
   design doc stands behind it.
4. I pick the findings and post the comments.

## Rules

- A skill asks at its own gates; I start the next one.
- One piece of work is a design plus its plan. A project with its own plan or
  decisions file reviews that one.
- Reviews run in a fresh session and name what they did not prove.
- Per drift I decide whether doc or code moves.
- A design review or `/code-review` runs again only after a substantial fix,
  once at most. The per-task fix rounds inside subagent-driven-development
  are not capped by this.
- A finding still open after the last round comes to me, never a ledger
  ruling.
- Finishing: 1 (merge locally) after green tests, or 3 (keep). Never 2, no
  push.
- `.egm/` and `.superpowers/` hold one piece of work. Files from another
  design: name them to me, delete only on my ok.
