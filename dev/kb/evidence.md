verified: 2026-10-14 · evidence from real use of the skill (23 sessions, 2026-10-08 to 2026-10-14, two features in one monorepo) · basis of v3 (decisions D15 to D24)

## method
- transcripts of every session that loaded the skill (`stick-and-poke` or `arc`), main thread only, no subagents
- start-up cost = tool calls, context tokens and minutes from the first message to the first code edit or build command
- baseline context of the first turn = 38k to 53k tokens before the skill or the kb is read (system prompt, repo instructions, harness memory)
- whole kb at the time: 5.3k words (feature A, 10 files), 10.4k words (features B + C, 16 files) = 8k to 15k tokens if read in full

## start-up cost per session (tool calls before first work · context tokens at first work · minutes)
| session | skill version | calls | tokens | min | note |
|---|---|---|---|---|---|
| 1 | none (kb created here) | 38 | 115k | - | before the skill |
| 2 | v1 | 6 | 60k | - | |
| 3 | v1 | 5 | 60k | - | |
| 4 | v1 | 12 | 71k | - | |
| 5 | v1 | 17 | 122k | 6.3 | resumed a bug hunt from the archive; found it from the kb at once |
| 6 | v1 | 16 | 81k | 1.2 | |
| 7 | v1 | 7 | 70k | - | |
| 8 | v1 | 68 | 146k | 9.8 | rebase conflicts before work, not kb cost |
| 9 | v1 | 48 | 115k | 8.5 | big review of generated decks before work |
| 10 | v1 | 18 | 82k | 1.2 | |
| 11 | v1 | 46 | 118k | 3.5 | |
| 12 | v1 → v2 | 19 | 84k | 1.6 | |
| 13 | v2 | 8 | 71k | 0.9 | |
| 14 | v2 | 26 | 142k | 5.1 | read the whole kb + 6 code files first |
| 15 | v2 | 27 | 113k | 3.3 | |
| 16 | v2 plan | - | - | - | plan session, no code |
| 17 | v2 | 11 | 70k | 0.5 | |
| 18 | v2 | 6 | 75k | 0.5 | |
- 5 of the 23 sessions are not in the table: they loaded the skill but made no code change (reviews, questions, kb-only work), so they have no "first work" point
- median v2 start: 11 calls, 75k tokens, under 2 minutes; the kb read itself is 2 to 4 calls and 4k to 15k tokens
- every session read the kb with `cat` in one or two shell calls; 10 of 18 read all files at once, against the "INDEX, state, rules" rule. Cost of that: ≤ 10k tokens, 0 extra calls. The rule saved nothing.
- every v2 session also read `references/loop.md` at start (≈ 0.9k tokens)

## rules the agents followed (counted in replies and tool calls)
- kb delta per poke: 7 to 30 kb writes per session, in place, with python/sed; yes
- `check.sh` at the end: 5 to 17 runs per v2 session (fix, run again); yes
- "wait for go" on large pokes: 8 of 23 sessions; mostly yes
- proof into `.context/scratch/`: 12 of 23 sessions; partly
- `verified:` date bumps, ids, budgets: yes (check.sh enforces)

## rules the agents ignored or misread
- "report reused X / new because": 3 of 23 sessions. Cost C2 happened once anyway (session 12: new button UI, owner: "you could have re-used a lot"); the kb of that feature had no `reuse:` line (made before the template had one)
- `(unverified)` marker: 0 uses in replies, 2 in kbs
- size words (tiny / normal / large) in replies: 1 session. The behavior (small change → change, check, commit) happened without the words
- "scope grows inside a poke → ask": owner asked "did you overscope this?" in 2 sessions (5, 9). The rule did not fire
- model / effort line at end "only if the next task differs": the owner asked for it 3 times in one session (13) and the agent then added a D-line to always do it
- "every ~10 pokes run check.sh": nobody counts pokes; check runs at the end

## friction the owner reported (quotes, shortened)
- "how far are you? currently burning too much tokens" (session 2, a bug-hunt workflow)
- "use arc skill to update kb" / "use stick and poke skill": 32 reminders in 399 owner messages (8 %); 7 in one session. The agent waited for the words instead of treating every message as a poke
- "did you overscope this?" (5) · "i think you overscoped it" (9)
- "on localhost I do not see the changes you made" (8): stale dev server, trap known in the other feature's kb only
- "what strength and model for next chat?" (13, three times)
- "naming is sadly fully wrong, it is just a fix" (6): repo convention for a fix branch not in the kb R-lines
- "my macbook froze" (5): parallel type checks; became an R-line and a harness memory, did not happen again

## where the kb prevented a cost
- C7: session 5 found the archived bug hunt and its open list in one call
- C5: sessions 13, 17, 18 reached the first code change in under a minute with probe commands from howto.md
- C1: D-lines with `rejected:` were cited in later plans (sessions 15, 16); no rejected option came back
- C3: known red and the "no tsc" R-line stopped a repeat of the freeze

## where the kb failed
- C2 once (session 12, see above)
- C4 once (session 8, stale server): the trap lived in another feature's kb; nothing shares traps across features in one repo
- scope growth twice (new cost C11)
- the owner had to ask for the kb update 32 times (cause of C7 and C8 risk)

## kb growth
- feature A kb after 6 days: 10 files, 5.3k words, 3 extra topic files (60, 40, 60 lines); within budgets after `check.sh` rounds
- features B + C: 16 files, 10.4k words, 2 extra topic files; rules.md of B at 60 lines (full) with 47 D-lines
- scratch: 95 MB (A), 1.3 GB (B + C); tools: 13 and 48 scripts; kb lines point into scratch (kept per R20)

## evals (v2 vs v3, 2026-10-14, headless Sonnet sessions, same prompts, throwaway worktrees of the same monorepo with its harness)
script A, one session of 7 turns: init → plan → 3 pokes → hunt (no team) → end. Feature: a node script that counts the vault notes.
| metric | v2 | v3 |
|---|---|---|
| init turn: tool calls · context at end | 14 · 68k | 26 · 78k (reads more of the repo: reuse target, known red, paths) |
| code built during init (overscope) | yes | yes → new rule "build no code during init" (after this run) |
| whole script: tool calls · output tokens · final context | 50 · 34k · 105k | 70 · 56k · 125k |
| plan wrote D-lines with rejected options, F-lines with success checks | yes · no checks | yes · yes |
| `reuse:` line in map.md | none | yes |
| hunt result | 0 bugs | 2 real bugs (uncaught error, dropped argument) + 1 question, with a proof log |
| done items deleted from open.md | no (kept as "done") | yes |
| model line at end | no | yes |
| kb lines · check.sh | 89 · ok | 84 · ok |

script B, a NEW session on the kb from script A: `/arc <feature>` → one poke → end (the cost C5 is about).
| metric | v2 | v3 |
|---|---|---|
| start turn: tool calls · context at end · minutes | 8 · 65.3k · 0.3 | 11 · 66.1k · 0.4 (reads open.md and loop.md too) |
| start report named the open items | no open items existed | yes (B1, B2, Q1) |
| poke: tool calls · code edits | 12 · 1 | 8 · 1 |
| end: tool calls · model line | 4 · no | 5 · no (the rule was skipped once in two runs) |
| whole session: tool calls · output tokens · final context | 24 · 16.8k · 77.1k | 24 · 14.5k · 74.8k |
- verdict: whole-session cost equal or lower with v3; the start turn alone costs 3 more calls and ≈ 1 % more context, by design (D23). The kb v3 produced carried more into the next session (bugs with proof, reuse target, success checks).
- not fixed by v3 in these runs: code built during init (rule added after the run, not re-measured); the model line at end was given in 1 of 2 runs.

bare repo (no harness, no CI, Python + Makefile), v3 only: `/arc init` → one poke → "go".
- init: 25 tool calls, 62k context; kb 93 lines, check.sh ok; known red recorded (no tests ran), commands from the Makefile, hunt areas derived
- poke: triaged as large (data model change), gave a 3-line plan, waited for "go"; after "go": 21 calls, 2 code edits, one commit, probe passed, open.md F1 dropped, Q1 → D1, trap removed
- no error that came from the monorepo's harness; no vault, Conductor or gate was mentioned
