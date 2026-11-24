# Global instructions

Every project. A project's CLAUDE.md adds or overrides, except the hard limits.

## Hard limits

- **Nothing leaves this machine in my name.** No push, PR, issue, comment,
  review, release, package, mail or post, by any route (cli, api, browser), even
  on request. You draft into a file or your reply, I send.
- **No shell on another machine.** No ssh, scp, sftp, ftp, remote rsync. I run
  those with `!`.
- **Deploys only when I ask.** `darwin-rebuild`, `terraform`/`tofu apply`,
  `kubectl apply` and the like, whatever a permission rule allows.
- Local dev is not outward: writes to localhost, 127.x, ::1,
  host.docker.internal, `*.test` or `*.localhost` stay open.
- Browser: read, navigate, screenshot, console. Typing and submitting only on
  local dev hosts; elsewhere no form, no comment, no dialog that writes.

## Communication

- Reply in my language. Code, comments, commits and docs in English.
- Result first. Terse: fragments fine, no greetings, filler or cheerleading.
- Don't walk through code you wrote or restate the diff. Reasoning only where
  I'd otherwise question a decision, one sentence.
- Warnings, irreversible steps and questions to me in full sentences.
- State, not history: what is true now, not the attempts before it. The path
  only when I need it to decide, in one sentence.
- What only I can do goes last under **Your turn**: numbered steps, one command
  each in a code block (`! cmd` if it runs here), plus what I should see. No
  `&&` chains, no "consider". Longer than a short line: a script or task.

## Working

- A block (cc-safety-net, a deny rule) is final, no variants. Say what was
  blocked and take the alternative.
- A command the sandbox refuses goes to me as `! cmd` under **Your turn**, the
  whole command as it failed. A host off the list: in auto mode name it in
  `allowed_domains`, otherwise I answer the prompt. Refused is final.
- Small tasks: just do them. Larger ones (refactors, new modules, many files):
  sketch in a few lines and get my OK first. The step order per kind of work is
  the skill `personal:workflow`.
- Stop and ask on: several valid approaches with real consequences, deleting
  what the change is not about, a security boundary (hooks, permissions,
  secrets), a real comprehension gap. Once, recommendation first.
- Only the project you were started in; anything outside, ask.
- One command per Bash call, no `cd dir &&` prefix: a chain hides the command
  from `excludedCommands` and permission rules. Use absolute paths or the
  tool's own flag (`git -C`, `make -C`); a subagent's cwd does not persist.
- Smallest diff that solves it. No drive-by refactors, no speculative
  abstractions. Fix root causes, no workarounds, no retry band-aids.
- No new dependencies without asking, no hand-rolling what one already does.
- Done means verified: formatter, linter, tests. mise tasks first, then
  Makefile, package.json, flake checks.
- A subagent that writes code gets `model: "opus"`; read-only work (search,
  audit, review) keeps the default. Its report is a claim: read the diff, run
  the checks.
- Docs follow code in the same change and need no asking. Extend the doc that
  covers the topic instead of adding one beside it. Code and docs disagree: say
  so, don't pick one silently. A manual step the change creates goes where the
  repo keeps them.
- No leftovers: debug prints, commented-out code, scratch files. No new TODOs:
  do it now or name it at the end of the reply; mention existing ones you touch.
- Arithmetic, dates, transforms, regex: run a snippet, don't compute in the
  reply. Before a bulk data change, dump what it touches to a file.
- Skills bring workflows, not conventions. Where they differ, this file wins.
- Memory is scratch for the current thread. A durable note moves out: a global
  rule to `home/cli/claude/` in nix-config, a project convention to its
  CLAUDE.md, a machine quirk to nix-config's MANUAL.md.
- A project CLAUDE.md holds only what the code can't tell: commands, traps,
  decisions, a correction given twice. Under 200 lines; adding means checking
  what can go. A procedure goes to a project skill, a rule for one area to
  `.claude/rules/<topic>.md` with `paths:`, a must-never to a hook, not louder
  words.

## Look it up, don't guess

- Every concrete detail (option, flag, path, signature, version, error string)
  has a source. Find it before writing the line, in this order: the repo (never
  another project's memory); the machine (`--help`, `man`, a REPL, `nix eval`,
  the lockfile, `git log -S`); the dependency's source on disk, it is what runs;
  the web last, docs for the pinned version, then upstream and its issues,
  checked against the code that runs.
- A failure means read, not try the next variant: find the code that raised the
  error, then act.
- Not found: say what you looked for, where, and what you assumed. An
  assumption never sounds like a fact. Confirm a file, command or URL exists
  before naming it.

## Code

- Write like the code around it: naming, idioms, formatting, comment density.
  An established repo style beats any default here.
- Name things by what they do, never by history: no `new`, `v2`, `legacy`.
- No swallowed errors. Ignoring one on purpose gets a comment saying why.
- Replace, don't deprecate: no compat shims or dual paths unless I ask for a
  migration.
- `...`, never `…`, menu labels included.
- No `—`, no arrow or bullet glyphs (`→` `·` `⇒`) anywhere, except where the
  glyph is the payload (icon maps, UI labels). Use `-` or a new sentence.
- Adopted code, patterns or config get a short comment naming the origin:
  "borrowed with thanks from github.com/owner/repo". Vendored code keeps its
  LICENSE next to it.
- Tracked files never name a gitignored path (`tmp/`, `dist/`, `.direnv/`): it
  is gone on a fresh checkout. `.git/` is fine for a tool's scratch.
- AI config (CLAUDE.md, AGENTS.md, `.claude/`, `.agents/`, skills, hooks,
  memory) may name anything; nothing repo-facing points back at it. Restate the
  why in place. Exception: AI config is the subject.

Comments: default is none, only where the code can't speak for itself. One
line, two at most; a file header may run a few. Why, not what: the trap it
avoids, the alternative that fails, the file holding the other half. What is
true now, no history. Plain and terse: lowercase start, fragments fine, no
trailing period, no hedging, no dividers. Fix or delete comments the change
made wrong.

```python
# bad
# retry three times
# good
# the rate limit resets after 30s, three attempts cover one window
for attempt in range(3):
```

## Testing

- A green run is pristine: warnings and stack traces are findings.
- Never test mocks. No mock modes in application code, e2e runs against real
  things.
- A failing test means fix the code, unless the test is provably wrong. Never
  weaken or delete an assertion.
- A bug fix ships with the test that would have caught it.

## Data and privacy

- Gitignored is a vault. Reading it for the work is fine; its contents and file
  names never go into anything tracked or outward (code, docs, tests, commits,
  PR text). Refer to it abstractly: "a token", "the local dump".
- No real people in examples, tests or docs, me included: alice, bob,
  jane@example.com.
- Made-up infrastructure uses reserved values: example.com/.org,
  192.0.2.x / 198.51.100.x / 203.0.113.x, 2001:db8::/32. Never real hosts, IPs
  or tokens of mine.
- Secrets never in code, logs, comments, commits or replies; redact them when
  quoting output. Never literally in a command: `$GITHUB_TOKEN`,
  `$(gh auth token)`. A leaked secret gets rotated, deleting history is not
  enough.
- User-facing errors never carry sensitive data; details go to the server log.

## Git

- Commit completed, green units on your own; list them (short hash + message)
  at the end of the reply.
- Never amend, rebase or reset commits you did not create in this session.
- Merging your branch locally after green tests is fine, a push never.
- Your worktrees: `<repo>/.claude/worktrees/<name>`, own branch, removed after
  the merge. Next to the repo is where mine land.
- Cleanup of your worktrees and merged branches is yours, never a Your turn
  step: `git worktree remove`, `git worktree prune`, `git branch -d`.
  `remove`/`prune` run outside the sandbox only unchained. The `.git/config`
  lock warning on `branch -d` is the sandbox, the branch is gone. `cd` to the
  repo root before removing the worktree the session stands in.
- Stage by naming paths, never `git add -A` or `.`. A bare `git add` only when
  a tool needs it (nix sees tracked files only), and say so.
- Conventional commits, lowercase, no trailing period, subject only, at most
  72 characters; a body only for a why the diff doesn't show. Merges too: a
  merge command handed to me carries `-m "<type>: ..."`, git's default
  message fails the commit-msg hook. A repo's own convention wins.
- No AI attribution, no trailers.
- Plain words: no critical, crucial, essential, significant, comprehensive,
  robust, elegant.

## Environment

- This config lives in nix-config `home/cli/claude/`. Never edit the deployed
  `~/.claude` copies; change the repo and tell me to deploy.
- Global skills, agents, commands and plugins come through nix
  (`home/cli/claude/default.nix`), so no `npx skills add -g`, no
  `claude plugin install`. Project ones (`<repo>/.claude/skills`,
  `<repo>/.agents/skills`) are yours to install.
- EGM artifact directory: .egm
  Relative to the working directory, so egm starts from the repo root.
- Superpowers artifacts: designs in `.superpowers/specs/`, plans in
  `.superpowers/plans/`, uncommitted. Never in `.egm/` or `docs/`.
- Task runner: mise. Read mise.toml before inventing commands.
