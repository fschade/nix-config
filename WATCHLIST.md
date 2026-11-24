# watchlist

tools looked at and not (yet) adopted: why, and what would change the answer.
adopted ones live in the config, not here.

## revisit

### arcbox (github.com/arcboxlabs/arcbox), from 2026-11-25
orbstack replacement. the only reason for the orbstack subscription is memory
returning to macos. arcbox's default `Vz` backend cannot return it, only the
`hv` backend reclaims via free page reporting. at the revisit: default backend
switched, hv virtiofs benchmarked (`docs/benchmarks/`), balloon fix c7ace6f and
host sandboxes (adr 0011) released. then a one-week side by side:
`abctl system backend hv`, `abctl migrate from orbstack --dry-run`,
`docker context use arcbox`, measure `arcbox-daemon` footprint after stopping a
big stack against orbstack 2.2.4. if it wins: cask plus
`~/.config/arcbox/config.toml` here.

### kiri (github.com/libracoder/kiri), with arcbox
orbstack replacement in rust, first release 2026-11-02, one main author.
virtualization.framework, claims a balloon plus vm sleep after 60s idle. own
runtime without runc/dockerd, so compatibility is the open risk. at the
revisit: still alive, more maintainers, a measured memory-return figure.

### open-code-review (github.com/alibaba/open-code-review)
ai review cli `ocr`. built and dropped 2026-07-31: unproven on my stack, skips
nix files. its delegate mode (`ocr delegate ...`, claude plugin
`/open-code-review:delegate-review`) reviews with the host agent's model, no
own llm key. test: one real go repo, as a project skill. if the findings are
good: `buildGoModule`, `subPackages = ["cmd/opencodereview"]`, binary renamed
to `ocr`, nixpkgs go was enough at v1.8.3.

### skillevaluator (github.com/NVIDIA/SkillEvaluator)
scores agent skills. tier 1 is static, no key: run it once over
`home/cli/claude/plugin/skills` with `uvx`, install nothing. tier 3 (with vs.
without skill, docker plus api key) overlaps skill-creator's eval. experimental,
no sla.

### plannotator (github.com/backnotprop/plannotator)
browser ui to annotate claude's plan-mode plans, diffs and markdown, feedback
goes back to the agent. hooks `PermissionRequest` on `ExitPlanMode`. my plans
live in egm docs, so the open question is whether annotating an `.egm` draft
beats the reviewers. its installer writes `~/.claude`, so it would come through
nix: binary plus the hook in `home/cli/claude/settings.json`, and
`PLANNOTATOR_SHARE=disabled`, `PLANNOTATOR_JINA=0`, `PLANNOTATOR_AI=disabled`.
by default shares go to share.plannotator.ai and urls to jina, both outward.

### superpowers trial (github.com/obra/superpowers), adopted on trial
built in `home/cli/claude/plugins.nix` without hooks, using-superpowers, tdd
and writing-skills. risks: subagent-driven-development is token-heavy
(upstream #2551, #2612), v7 brainstorming asks many questions (#2530). trial
on the next odus feature: compare `/session-report` tokens per subagent call
with the week of 2026-11-17. if it does not pay off: drop the input and the
plugin, move this entry to rejected with the numbers.

## rejected

- dory (github.com/Augani/dory): orbstack replacement, single maintainer.
- loopforge (github.com/Tencent/LoopForge): design, build, review, test gates
  for coding agents. the egm workflow does the same; its platform takes the
  docker socket.
- claude-bughunter (github.com/elementalsouls/Claude-BugHunter): offensive bug
  bounty against external targets, not code review. installer edits `~/.zshrc`
  and `~/.claude`, unpinned.
- subagent collections (github.com/VoltAgent/awesome-claude-code-subagents,
  github.com/wshobson/agents, github.com/msitarzewski/agency-agents,
  github.com/navin4078/awesome-claude-code-agents): generic personas of 3-7 kb,
  many without a `tools` limit. every installed agent's description sits in
  each session's context. own agents instead, written from tasks that recur.
  github.com/hesreallyhim/awesome-claude-code is a link list to browse.
- claude-trading-skills (github.com/tradermonty/claude-trading-skills):
  analysis skills for trading, paid data apis. only as a project skill if
  trading becomes a thing.
- agent-teams (github.com/wshobson/agents, plugin agent-teams): needs the
  experimental agent-teams flag and tmux mode, no review per task, a paid tier.
- feature-dev (github.com/anthropics/claude-plugins-official): its agents
  cannot run Bash or tests and there is no implementer agent.
