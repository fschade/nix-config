---
name: workflow
description: The user's step order for a feature or big decision (egm brainstorm, draft, review, build, code review, drift report) and for reviewing a PR. Use when deciding which step or skill comes next, whether a step needs a fresh session, or where a piece of work stands.
---

# Workflow

## Feature or big decision

1. `/egm:egm-brainstorm <idea>` writes a brief.
2. `/egm:egm-draft` turns it into a design doc.
3. Fresh session: `/egm:egm-review <doc>`, resolve with `/egm:egm-resolve` in
   the draft session. What isn't taken is an accepted trade-off.
4. Fresh session: build to the doc on its own branch. A build far off the doc
   means fix the doc first.
5. Fresh session: `/code-review <branch>`.
6. Fresh session, before the merge: `/egm:egm-drift-report <doc>`, then clear
   `.egm/`.

A plan that already stands skips to step 4.

## PR review

1. Read the description and linked issue.
2. `gh pr checkout <pr>`, run the tests.
3. Fresh session: `/code-review <pr>`, plus `/egm:egm-drift-report <doc>` if a
   design doc stands behind it.
4. I pick the findings and post the comments.
