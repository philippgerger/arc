# Stick & Poke

The loop after the wireframe: the owner pokes (bug, feature, tweak, question), the agent sticks it in, the kb learns, repeat until the feature is done. Goal: every next agent starts fast and never repeats a mistake.

## prompt (paste to start or continue)
> Use the stick-and-poke skill on `<feature>`. Start the dev setup if down (kb howto.md). Then wait for my pokes.

## start of chat (≤ 2 min, ≤ 200 lines read)
1. Read `.context/kb/<feature>/` INDEX, state, rules. Read map/traps/howto/open only when a poke needs them.
2. Check state.md against reality (branch, `git status`, `git log -1`, dev setup up). Fix state.md if it lies. Uncommitted changes you did not make → ask before touching them.
3. Never read `_archive/` or old chats.

## one poke (repeat per item; a message with 5 items = 5 pokes)
1. TRIAGE: kind B/F/T/Q, size S/M/L, one observable success check (e.g. "export of 2 pages gives 2 files").
   - Q: answer from code, not memory: look first, then skip to REPORT (kb delta only if you learned a fact worth keeping).
   - S/M: do it. L (new model, >~5 files, or contract redesign): 3-line plan + recommendation, wait for "go".
2. LOCATE: map.md → files. Miss → search → add the line to map.md.
3. EVIDENCE BEFORE: read traps.md, then reproduce the bug / see the current behavior with the probe in howto.md (UI, CLI run, request, or a failing test — whatever fits the change). A bug that has no test yet → write the failing test first when the repo has a test setup for that layer.
4. CHANGE: smallest change that meets the check; reuse existing code; obey rules.md.
5. EVIDENCE AFTER: the per-poke checks of howto.md (typecheck, lint, tests of the touched area) + the same probe. Keep the proof the owner can see: screenshot, output, or test name.
6. COMMIT: one local commit per poke in the repo's commit style. Push only per rules.md.
7. KB DELTA (≤ 5 lines, edit in place, right after the commit):
   - new/renamed file or key identifier → map.md
   - the owner corrected or decided something → rules.md `D<n>` (their intent, short)
   - a trap cost time → traps.md (symptom → cause → fix)
   - done item → delete from open.md; found item → add to open.md
   - commit/PR/stack/probe-data change → state.md
8. REPORT: what changed, check met/not met, the proof, flags the owner's rules ask for, open calls.

## checkpoints
- every ~5 pokes or on "check": scope review (see `references/ship.md` step 4); condense any kb file over budget; bump `verified:`.
- on "push"/"merge ready": `references/ship.md`.
- many open bugs or before ship: `references/bughunt.md`.
- chat end: `references/end-of-chat.md`.

## why this shape
- kb is written per poke, not at chat end: chats die without warning; small deltas stay true.
- decisions are kept as D-lines: the most expensive failure is an agent re-doing what the owner already rejected.
- traps are kept: the second most expensive failure is re-debugging a known tool quirk.
- read budget is fixed: a fast start beats a complete start; the map points to code, the code is the truth.

## anti-patterns
- history in the kb ("we tried X, then Y") → only the current truth.
- prose, tables of prose, copies of committed docs, copies of code.
- a fix without evidence before and after.
- batching kb updates to "later".
- widening scope inside a poke (name it, add to open.md, ask).
