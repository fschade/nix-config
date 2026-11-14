---
name: retro
description: Runs an end-of-session retrospective. It collects what went well, what went badly and what to do differently, and turns each lasting learning into one instruction in the right place for this project (CLAUDE.md, CLAUDE.local.md, .claude/rules, a skill or a hook proposal). Use when the user wraps up a session and asks for a retro, lessons or learnings.
disable-model-invocation: true
---

<!-- flow borrowed with thanks from github.com/anthropics/claude-plugins-official (claude-md-management) -->

# Retro

Look back over this session and record only what the next session in this
project would otherwise get wrong. Nothing gets written before the user says OK.

## 1. Collect

Read back through the whole conversation:

- corrections the user typed, and anything they had to say twice
- mistakes Claude made more than once, and wrong assumptions
- blocks, detours, failed commands and what finally worked
- what went well and should stay that way
- what should be done differently next time, by Claude or in the project

Show this list in short lines under three headings: went well, went badly,
do differently.

## 2. Filter

Each item becomes one concrete instruction or is dropped. Drop it when:

- it was a one-off and won't come back
- the code, a config file or `--help` already tells it
- it restates a rule that is already loaded

"Went well" only stays as a keep-doing instruction. Write each instruction so
it can be checked: "run `mise run check` before a commit", not "be careful".

## 3. Route

Pick one target per instruction:

| Learning | Target |
| :- | :- |
| convention of this project, own repo | `CLAUDE.md` at the repo root |
| convention of this project, someone else's repo | `CLAUDE.local.md`, listed in `.git/info/exclude` |
| only for one directory or file type | `.claude/rules/<topic>.md` with `paths:` frontmatter |
| a procedure of several steps | a project skill in `.claude/skills/<name>/SKILL.md` |
| must never happen, no exceptions | a hook: describe it, don't build it here |
| applies to every project | draft for nix-config `home/cli/claude/` |
| quirk of this machine | draft for nix-config `MANUAL.md` |

This project is the default. A global or `MANUAL.md` draft needs a second,
named project or machine where the same instruction would have prevented the
same mistake; without one it goes to this project. A finding about the harness
or the sandbox is a question to the user, not a rule.

Own repo: the remote owner or the commit authors are the user. When unclear,
ask once. Outside the current project, write nothing: put the draft text in the
reply and name the file it belongs in.

Also read this project's auto memory (`MEMORY.md` and its topic files). A note
that holds beyond this thread is routed the same way and then removed from
memory; name the scratch that remains.

## 4. Budget

A target CLAUDE.md stays under 200 lines. If an addition pushes it over, or it
already is, propose cuts in the same diff: outdated lines, duplicates, anything
the code tells. Read what is there first: new lines extend the section that
covers the topic, follow the file's style and never contradict a line without
replacing it.

## 5. Propose and apply

Per target, show:

```
### <path>
Why: <one line>
<diff>
```

Ask once for all targets, apply only what the user approves, then name what
landed where in one line each. Commit approved changes in tracked files as
`docs(claude): ...` unless the repo has its own convention.
