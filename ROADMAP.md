# ARC roadmap

Not part of the skill (SKILL.md never points here). Decisions with reasons: `dev/kb/decisions.md`. Research: `dev/kb/research.md`. Evidence from real use: `dev/kb/evidence.md`. The v3 review table: `dev/kb/review.md`.

## Goal

The default skill for building a big feature inside an existing product: a tiny memory that makes every next session start fast, keeps the owner's decisions, and never slows the agent down or fights the harness. Works in any repo, with or without a harness, in Claude Code and Codex.

## Costs it must prevent

Every rule in the skill has to prevent one of these. If it does not, it gets cut.

| # | cost | prevented by | seen in real use |
|---|---|---|---|
| C1 | agent redoes or re-proposes what the owner rejected | D-lines with `rejected:`, read at start | prevented: rejected options cited in later plans, none came back |
| C2 | feature works but looks like a separate app | `reuse:` lines, LOCATE names the part it copies, check.sh reports a map without `reuse:` | happened once in a kb without `reuse:` lines |
| C3 | change 9 silently breaks change 3 or an old feature | evidence before and after, shared code → probe a caller, known red in state | one regression shipped to staging (nav lost on a page-list write) |
| C4 | agent says "done" when it is not | fresh output rule, success check per poke | once: a stale dev server showed old code |
| C5 | every session spends 10+ minutes finding how to run the app | howto.md from CI + build files, tools/ | median v2 start: 11 tool calls, under 2 minutes |
| C6 | agent destroys or leaks owner data, files or shared history | never delete or move outside the kb, no secrets in the kb, never force-push a shared branch, never merge, small teams | a 1.3 GB scratch dir that tools still read; secrets check fired on one real kb |
| C7 | session ends half done | `/arc end`: state true, next prompt, model line | an archived bug hunt was resumed in one call |
| C8 | kb goes stale or bloated and gets ignored | budgets, line length, ids, `verified:` dates, "code wins", `check.sh` | budgets held with check.sh rounds; today 2 and 13 old findings (long lines, one dead path, one duplicate id) wait for a touched-lines fix |
| C9 | skill too heavy, so it gets skipped | tiny / normal / large pokes, kb never blocks, one entry point | one owner complaint about token burn (a bug-hunt workflow, not the kb) |
| C10 | cannot tell whether a skill change helped | evidence.md (transcript mining), evals | v3 measured against v2 (`dev/kb/evidence.md`) |
| C11 | a poke grows beyond the ask | "a poke covers what the owner asked; extras → open.md", report names extras | owner asked "did you overscope this?" in 2 of 23 sessions |

## Status

| item | state |
|---|---|
| v1 portability fixes (POSIX sh, any repo, no personal refs) | ✅ |
| v2: rename to ARC, `/arc <cmd>`, light by default, D-lines, `reuse:`, hygiene, `init.sh --from`, `check.sh`, README | ✅ |
| v3: review against 23 real sessions and 15 sources; every message is a poke; code wins; extras to open.md; harness section; stale infos in `check.sh`; `$arc` for Codex | ✅ |
| evals: init + plan + 3 pokes + hunt + end on a monorepo with a harness and on a bare repo, v2 vs v3 | ✅ v3 review, `dev/kb/evidence.md` § evals; repeat after the next rule change |
| trigger tests (fires on `/arc`, "continue X", a repo with `.context/kb/`; not on plain "ship" without a kb) | ⏳ |
| hooks (session start reads kb, pre-compaction kb delta) as an optional plugin | ⏳ phase 4, only with evidence that a hook beats the text rule |
| product vocabulary · post-release signal · review comments → rules | ⏳ maybe |

## Cut (and why)

| idea | why not |
|---|---|
| checks.json with `passes` flags, EARS format | a second tracker next to open.md; weight per poke > value at this scale |
| I-lines file (must not change) | an R-line does the same |
| `_repo/` shared kb across features | harness memory and CLAUDE.md already hold repo-wide lessons; double place |
| cold-start test at every end | a subagent per session costs more than it finds; part of the evals instead |
| scope review every ~5 pokes | token cost; kept at ship and on demand; v3 adds the cheaper "extras → open.md" rule |
| model-setup blocks at end | harness-specific; one line instead (v3 makes that line unconditional) |
| spec docs per feature, personas, test-first everywhere, progress log, transcripts, embeddings | heavy, or history |
| 28-day deletion of unused lines | a trap unused for 28 days can be the most valuable line; `verified:` age is an info line instead |
| AI compression of transcripts into memory | history; needs a tuned model to keep decisions |
| full-text search over the kb | a 15k-token kb fits in one read |
| "report reused X / new because" wording, size words in replies, "every ~10 pokes" check | never followed in 23 sessions; the behavior is kept as an action, the wording is not |
