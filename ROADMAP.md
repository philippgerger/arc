# ARC roadmap

Not part of the skill (SKILL.md never points here). Decisions with reasons: `dev/kb/decisions.md`. Research: `dev/kb/research.md`.

## Goal

The default skill for building a big feature inside an existing product: a tiny memory that makes every next session start fast, keeps the owner's decisions, and never slows the agent down or fights the harness.

## Costs it must prevent

Every rule in the skill has to prevent one of these. If it doesn't, it gets cut.

| # | cost | prevented by |
|---|---|---|
| C1 | agent redoes or re-proposes what the owner rejected | D-lines with `rejected:`, read at start |
| C2 | feature works but looks like a separate app | `reuse:` lines, "reused X / new because" in reports |
| C3 | change 9 silently breaks change 3 or an old feature | evidence before/after, shared code → probe a caller, known red in state |
| C4 | agent says "done" when it isn't | fresh output rule, success check per poke |
| C5 | every session spends 10+ minutes finding how to run the app | howto.md from CI + build files, tools/ |
| C7 | session ends half done | `/arc end`: state true, clean scratch, next prompt |
| C8 | kb goes stale or bloated and gets ignored | budgets, line length, ids, `check.sh` |
| C9 | skill too heavy, so it gets skipped | tiny/normal/large pokes, kb never blocks |
| C10 | can't tell whether a skill change helped | evals (phase 3) |

## Status

| item | state |
|---|---|
| v1 portability fixes (POSIX sh, any repo, no personal refs) | ✅ |
| rename to ARC, `/arc <cmd>` commands, README | ✅ |
| light by default: size-scaled loop, harness first | ✅ |
| D-lines keep rejected options · `reuse:` lines · root cause first · fresh evidence · known red at init | ✅ |
| hygiene from the bcp example: ids, ≤ 200 chars, scratch vs tools, end cleans scratch | ✅ |
| `init.sh --from` (move a kb to another checkout) | ✅ |
| `scripts/check.sh` (budgets, ids, dead map paths, secrets, scratch size) | ✅ |
| evals: init + 3 pokes on a Python CLI, a web app, a Go service; cold start from kb alone | ⏳ phase 3, before sharing widely |
| trigger tests (fires on `/arc`, "continue X"; not on plain "ship" without a kb) | ⏳ phase 3 |
| hooks (session start reads kb, pre-compaction kb delta) as an optional plugin | ⏳ phase 4 |
| product vocabulary · post-release signal · review comments → rules | ⏳ maybe |

## Cut (and why)

| idea | why not |
|---|---|
| checks.json with `passes` flags, EARS format | a second tracker next to open.md; weight per poke > value at this scale |
| I-lines file (must not change) | an R-line does the same |
| `_repo/` shared kb across features | harness memory and CLAUDE.md already hold repo-wide lessons; double place |
| cold-start test at every end | a subagent per session costs more than it finds; part of the evals instead |
| scope review every ~5 pokes | token cost; kept at ship and on demand |
| model-setup blocks at end | harness-specific; one optional line instead |
| spec docs per feature, personas, test-first everywhere, progress log, transcripts, embeddings | heavy, or history |

## Phase 3 evals (next)

- repos: one Python CLI, one web app with a UI, one Go service
- run: `/arc init` → 3 pokes → `/arc end` → fresh session `/arc <feature>` + a question only the kb can answer
- score: howto commands run as written · map paths exist (`check.sh`) · resume answer correct · tokens read at start · ceremony time per tiny poke
- use the skill-creator eval harness; compare against no skill
