# Workflow

Small work goes straight to the build. The design steps are for what is
expensive to undo: a format, the architecture, a security boundary. The steps
per kind of work are in the skill `personal:workflow`. A bug fix: the fix and
its test, then `/code-review`.

## Rules

- A skill asks at its own gates; I start the next one.
- One document per piece of work. A project with a plan or decisions file
  reviews that one.
- Reviews run in a fresh session and name what they did not prove.
- Per drift I decide whether doc or code moves.
- Re-review a stage only after a substantial fix, once at most.
- `.egm/` holds one piece of work. Files from another design: name them to me,
  delete only on my ok.
