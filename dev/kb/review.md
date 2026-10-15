verified: 2026-10-14 · v3 review: every rule, file, command and script of v2 with keep / change / merge / cut, one reason each, linked to a cost (ROADMAP.md) · evidence: `evidence.md` · research: `research.md`

## SKILL.md
| item | decision | reason (cost) |
|---|---|---|
| description | change | add "`.context/kb/` exists" and "$arc" (Codex) as triggers: 32 owner reminders in 399 messages because the skill waited for its name (C7, C8) |
| commands table | keep, add `$arc` | one entry point; Codex calls skills with `$name` (C9) |
| `/arc` arg parsing, "which feature" | keep | ambiguity costs a question per session (C5) |
| generic words only with a kb | keep | plain "ship" in a repo without a kb must not create `.context/` (C9) |
| old kb note (stick-and-poke) | keep, one line | two real kbs still carry the old pointer (compat) |
| init step 4 "build no code during init" | new | both eval runs (v2 and v3) built the script inside `init` because the purpose line named one (C11, evidence.md § evals) |
| init steps 1-4 | change | step 2 shrinks to one line of what to fill from where; the templates and kb-format hold the per-file detail (C8: one place) |
| "light by default" section | merge into "while a kb is in use" | same scope as core rules; one list instead of two (C9) |
| token budget "start reads INDEX, state, rules ≈ 150 lines" | change | 10 of 18 sessions read the whole kb anyway at ≤ 10k tokens; the rule saved nothing. New: read INDEX, state, rules, open; the rest when the poke needs it (C5) |
| "every later message is a poke" | new | 8 % of owner messages were reminders to use the skill or update the kb (C7, C8) |
| "code wins over a kb line; fix the line" | new | models detect stale memory badly (STALE: best 55 %); the rule names the tie-break (C8) |
| "a poke covers what the owner asked; extras → open.md" | new | owner asked "did you overscope this?" in 2 sessions; the old "scope grows → ask" rule did not fire (C11) |
| harness memory may hold one pointer | change | real harness memory holds pointer lines to kbs; the old "do not copy" left that unclear (C8) |
| truth = code, write per poke, one fact one place, never lose knowledge, scratch/tools, one writer | keep | each was a real defect or an owner rule (dev/kb/rules.md R13, R18, R19, R21) (C3, C7, C8) |
| never delete or move outside the kb; no secrets; never force-push a shared branch; never merge; team under 10 | keep | owner rules R17, R20 and the ship rules; cost C6 (loss or leak of data, files or shared history) |
| "with a repo workflow or harness" | new | WILD repos with a harness: the kb points to gates, review agents, docs and tickets, never copies them (C8, owner brief) |

## references
| item | decision | reason (cost) |
|---|---|---|
| loop.md start of session | change | add a ≤ 5-line status report: the owner asked "what is open and where did we leave off" (C5, C7) |
| loop.md TRIAGE with sizes | keep | small pokes ran as change-check-commit in practice (C9); the size words in replies were never used and are not required |
| loop.md "report reused X / new because" | change | said in 3 of 23 sessions, C2 happened anyway; the rule moves to LOCATE as an action ("name the existing part you copy") and check.sh reports a map.md without `reuse:` (C2) |
| loop.md evidence before / after, cause at file:line, probe a caller of shared code | keep | C3, C4; the nav regression (session 17) is the cost when skipped |
| loop.md kb delta list | keep, add ticket | C7; ticket is the one field a repo workflow needs that was missing |
| loop.md REPORT | change | add "anything you built or saw beyond the ask" (C11) |
| loop.md "every ~10 pokes check.sh" | cut | nobody counts pokes; check runs at end and when a file feels long (C9) |
| loop.md "why this shape" | cut | explanation, prevents nothing; the reasons live in dev/kb (C9) |
| loop.md anti-patterns | cut | duplicates of the rules above (C8: one place) |
| plan.md | keep, trim | used for 2 real plans; F-lines now carry their success checks, which the real open.md already does (C4) |
| hunt.md | keep, trim | used once with a team and once without; sequence rule for shared state was a real trap (R14) (C3) |
| ship.md | keep, trim | repo gates first, review agent of the repo, PR from the kb; no copy of harness rules (C3, C4) |
| end.md step 6 model line "only if the next task differs" | change | the owner asked three times in one session; now one line every time (C7) |
| end.md other steps | keep | C7, C6, R21 |
| kb-format.md | keep, add | ticket in state.md; R-lines as pointers to repo rules; "a changed D-line keeps its number, gets the date" (C1, C8) |

## scripts and templates
| item | decision | reason (cost) |
|---|---|---|
| init.sh | keep | POSIX, any subdir, no overwrite, `--from`; all tested (C5) |
| check.sh budgets, ids, long lines, dead paths, secrets, scratch infos | keep | the owner's own kbs showed every class of finding (C8) |
| check.sh new info: `verified:` older than 30 days | add | stale memory is the known weak point; a date is the one signal the kb already carries (C8) |
| check.sh new info: state.md branch ≠ current branch | add | cheapest "citation" check (Copilot pattern); info only because a kb may serve a worktree (C8) |
| check.sh new info: map.md has no `reuse:` line | add | the one C2 failure was in a kb without one (C2) |
| templates | keep, add `ticket: none` | one field; no migration, old kbs keep working |
| kb format | unchanged | existing kbs pass with no edit; no upgrade path needed |

## cut from the backlog (ROADMAP)
| idea | why not |
|---|---|
| hooks (SessionStart reads kb, SessionEnd snapshot) | harness-specific; the one public kit has no users or evidence; stays an optional phase-4 idea |
| 28-day deletion of unused lines (Copilot) | a trap unused for 28 days is often the most valuable line; `verified:` age as info instead |
| AI compression of transcripts into memory (claude-mem, Cognition compaction) | history, and needs a tuned model; D1 |
| full-text search over the kb (SQLite FTS5) | a 15k-token kb fits in one read; search adds a tool and no recall |
| a shared `_repo/` layer for traps across features | still a double place with harness memory; the one cross-feature miss (stale server) is a harness-memory line |
