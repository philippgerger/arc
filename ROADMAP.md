# Stick & Poke v2: roadmap

Not part of the skill (SKILL.md never points here). Working plan for the next version.

## Goal

The default skill for building a feature **inside an existing product**: small requests (pokes), a short memory (kb) that makes every next session start fast, fit the existing code, and not break what already works.

## What it buys us

Each idea below exists to prevent one of these costs. If an idea doesn't prevent one, it doesn't go in.

| # | Cost today | What prevents it |
|---|---|---|
| C1 | An agent re-does or re-proposes what the owner already rejected | D-lines with rejected options, kb read at start |
| C2 | The feature works but looks/acts like a separate app (own dialogs, own error style, own folders) | precedents, don't-copy list, reuse-first, standards from code |
| C3 | Change 9 silently breaks change 3, or breaks an existing feature | checks.json rerun, I-lines, callers of shared code, baseline |
| C4 | The agent says "done" when it isn't | checks.json `passes` flag-only, fresh evidence, definition of done |
| C5 | Every session spends 10+ minutes finding how to run and see the app | `_repo/howto.md`, probe scripts, smoke test at start |
| C6 | Lessons from feature A are lost for feature B | `_repo/` (rules, taste, traps, howto) |
| C7 | A session ends in a broken or half-done state; the next one starts by debugging | clean-state end rule, smoke test at start |
| C8 | The kb quietly goes stale or bloated and gets ignored | budgets, `kb-check.sh`, cold-start test |
| C9 | Skill too heavy for small features, so it gets skipped | small/large modes |
| C10 | We can't tell whether a skill change helped | evals on 3 repos, trigger tests |

## The full list

Verdict: ✅ v2 · ⏳ later · ❌ no. Effort: S = lines of text · M = file/script · L = machinery.
Source: own = from our review; others from the research (links below).

### Fit the existing product (C2)
| Idea | Source | Effort | Verdict | Phase |
|---|---|---|---|---|
| Precedents: 2–3 closest existing features, their patterns in map.md, copy unless a D-line says otherwise | own; confirmed by Agent OS `/shape-spec` | S | ✅ | 1 |
| Don't-copy list: legacy code the owner retires | own | S | ✅ | 1 |
| Reuse before building: search first; report "reused X" or "new because …" | own | S | ✅ | 1 |
| New dependency = L-size, needs the owner's "go" | own | S | ✅ | 1 |
| Standards found in the code, not only from instruction files | Agent OS `/discover-standards` | S | ✅ | 2 |
| Product vocabulary (the product's own terms) | own | S | ⏳ | — |

### Don't break what exists (C3, C4)
| Idea | Source | Effort | Verdict | Phase |
|---|---|---|---|---|
| Baseline at init: record what is already red | own; confirmed by Superpowers worktree step | S | ✅ | 1 |
| I-lines (must not change) in rules.md, checked at ship | own | S | ✅ | 1 |
| Shared code touched → find callers, probe those features | own | S | ✅ | 1 |
| Bugs: root cause at file:line before the fix | Superpowers systematic-debugging | S | ✅ | 1 |
| No "works" claim without fresh command output | Superpowers verification-before-completion | S | ✅ | 1 |
| checks.json: every poke's check, `WHEN … THE SYSTEM SHALL …`, `passes` flag; agents flip it, never edit or delete | own + Anthropic harness (JSON) + Kiro (EARS) | M | ✅ | 2 |
| Definition of done: all checks pass, I-lines hold, open.md has no B/Q | own; Anthropic harness | S | ✅ | 1 |
| Flag and rollback plan for stored data | own | S | ⏳ in plan step | — |

### Memory (C1, C5, C6, C8)
| Idea | Source | Effort | Verdict | Phase |
|---|---|---|---|---|
| D-lines keep the rejected options | own | S | ✅ | 1 |
| Flows in map.md: `action → file → file → result` | own | S | ✅ | 1 |
| Data pointers in map.md (type file, storage), never copies | own | S | ✅ | 1 |
| "Searched twice → write it down" | own | S | ✅ | 1 |
| Sort corrections: this feature (D-line) vs owner's taste (`_repo/`) | own | S | ✅ | 2 |
| `_repo/` shared kb: rules, taste, howto, traps | own; confirmed by Kiro steering | M | ✅ | 2 |
| Probe recipes as scripts in `.context/tools/` | own; Anthropic `init.sh` | S | ✅ | 1 |
| Agreed review comments → rules | own; Superpowers receiving-code-review | S | ⏳ | — |
| `kb-check.sh`: map paths exist, budgets, checks.json valid | own; BMAD validate mode | M | ✅ | 2 |
| Saving transcripts / chat summaries | — | — | ❌ history | — |
| Embeddings / search index | — | — | ❌ overkill | — |
| Bigger budgets | — | — | ❌ condense instead | — |

### Workflow (C7, C9)
| Idea | Source | Effort | Verdict | Phase |
|---|---|---|---|---|
| Small vs large: small = state, rules, map → loop | own; Kiro quick spec | S | ✅ | 1 |
| Session start: run the app + smoke test before new work | Anthropic harness | S | ✅ | 1 |
| Session end: clean, committed state; nothing half-done | Anthropic harness | S | ✅ | 1 |
| Plan via the harness's plan mode, output into kb lines | Agent OS v3 | S | ✅ | 1 |
| PR description built from the kb (D-lines, checks, gaps) | own | S | ✅ | 1 |
| Post-release signal (log line, metric) | own | S | ⏳ | — |
| Hooks: session start, before compaction, turn end | own | L | ⏳ | 4 |
| Three spec docs per feature | Kiro, Spec Kit | — | ❌ too heavy | — |
| Personas | BMAD | — | ❌ | — |
| Test-first for everything | Superpowers | — | ❌ only where a test setup exists | — |
| Progress log file | Anthropic harness | — | ❌ git log does it | — |
| More modes, dashboards, bigger agent teams | — | — | ❌ | — |

### Proof (C10)
| Idea | Source | Effort | Verdict | Phase |
|---|---|---|---|---|
| Evals: init + 3 pokes on a Python CLI, a web app, a Go service; score howto commands, map accuracy, resume from kb alone | own; skill-creator | M | ✅ merge gate | 3 |
| Cold-start test at end of chat: fresh subagent, kb only, 5 questions | own | S | ✅ | 1 |
| Trigger tests | own | S | ✅ | 3 |

## kb layout v2

```
.context/kb/
  _repo/              shared by all features
    rules.md          repo rules, standards from code, owner's taste
    howto.md          start, probe, per poke, ship gates, baseline
    traps.md          tool quirks
  <feature>/
    INDEX.md  state.md
    rules.md          R · D (+ rejected) · I (must not change)
    map.md            files · flows · precedents (+ don't-copy) · data pointers
    checks.json       [{id, when, then, how, passes}]
    open.md
```

Modes stay at 7. No new commands.

## Changes per mode

| Mode | Change |
|---|---|
| init | ask small/large; create `_repo/` once, reuse after; precedents; baseline |
| plan | harness plan mode; output = D-lines, I-lines, checks, precedents |
| loop | start: smoke test · B: root cause first · reuse search · new dependency needs "go" · shared code → callers · fresh evidence · new check |
| bug hunt | rerun checks.json + I-lines, then explore |
| ship | done = checks pass + I-lines hold; PR description from kb |
| end of chat | clean state · cold-start test · sort corrections |

## Phases

| Phase | Contents | Effort | Risk |
|---|---|---|---|
| 1 text | every ✅ marked phase 1 | S | low |
| 2 structure | `_repo/`, checks.json, standards from code, sorted corrections, `kb-check.sh`, init + migration of existing kbs | M | medium (format change) |
| 3 proof | evals, trigger tests; merge gate for 1+2 | M | none |
| 4 optional | hooks | M | harness-dependent |

## Open decisions (recommendation first)

1. checks: **JSON** (Anthropic: models overwrite it less) · or Markdown (matches the kb)
2. traps: **all in `_repo/`** · or a feature section too
3. precedents: **agent picks, owner vetoes** · or agent asks first
4. Superpowers text: **ideas only, own wording** · or copy with MIT credit

## Sources

- Anthropic, Effective harnesses for long-running agents: https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents
- Anthropic, Effective context engineering for AI agents: https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents
- obra/superpowers: https://github.com/obra/superpowers
- Agent OS: https://buildermethods.com/agent-os/concepts · v3: https://github.com/buildermethods/agent-os/discussions/310
- Kiro steering: https://kiro.dev/docs/cli/steering/ · specs: https://kiro.dev/docs/specs/index
- GitHub Spec Kit on existing projects: https://www.braingrid.ai/blog/github-spec-kit-tutorial-existing-project
- BMAD brownfield: https://cdn.jsdelivr.net/npm/@ptnglobal/bmad-method@4.43.1/docs/working-in-the-brownfield.md
- Cline Memory Bank: https://docs.cline.bot/features/memory-bank.md
