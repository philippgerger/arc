# Stick & Poke

The loop after the wireframe: Philipp pokes (bug, feature, tweak, question), the agent sticks it in, the kb learns, repeat until the feature is done. Goal: every next agent starts fast and never repeats a mistake.

## prompt (paste to start or continue)
> Use the stick-and-poke skill on `<feature>`. Start the dev setup if down (kb howto.md). Then wait for my pokes.

## start of chat (≤ 2 min, ≤ 200 lines read)
1. Read `.context/kb/<feature>/` INDEX, state, rules. Read map/traps/howto/open only when a poke needs them.
2. Check state.md against reality (branch, `git log -1`, stacks up). Fix state.md if it lies.
3. Never read `_archive/`, old chats, or the full vault.

## one poke (repeat per item; a message with 5 items = 5 pokes)
1. TRIAGE: kind B/F/T/Q, size S/M/L, one observable success check ("2×2 images place").
   - S/M: do it. L (new model, >~5 files, or contract redesign): 3-line plan + recommendation, wait for "go".
   - Q: answer from code, not memory. Look first.
2. LOCATE: map.md → files. Miss → search → add the line to map.md.
3. EVIDENCE BEFORE: reproduce the bug / see the current behavior in the running app (kb howto.md § probe). Read traps.md first.
4. CHANGE: smallest change that meets the check; reuse existing components; obey rules.md.
5. EVIDENCE AFTER: tsc + lint changed files + the same probe; screenshot for Philipp.
6. COMMIT: one local commit per poke (repo commit style). Never push unless the kb rules allow it.
7. KB DELTA (≤ 5 lines, edit in place, same commit time):
   - new/renamed file or key identifier → map.md
   - Philipp corrected or decided something → rules.md `D<n>` (his intent, short)
   - a trap cost time → traps.md (symptom → cause → fix)
   - done item → delete from open.md; found item → add to open.md
   - commit/PR/stack/probe-data change → state.md
8. REPORT: what changed, the check met/not met, picture, flags (`##API CHANGE!##`), the calls you made.

## checkpoints
- every ~5 pokes or on "check": subagent `scope-drift`; condense any kb file over budget; bump `verified:`.
- on "push"/"merge ready": `references/ship.md`.
- many open bugs or before ship: `references/bughunt.md`.
- chat end: `references/end-of-chat.md`.

## why this shape
- kb is written per poke, not at chat end: chats die without warning; small deltas stay true.
- decisions are kept as D-lines: the most expensive failure is an agent re-doing what Philipp already rejected.
- traps are kept: the second most expensive failure is re-debugging a known tool quirk.
- read budget is fixed: a fast start beats a complete start; the map points to code, the code is the truth.

## anti-patterns
- history in the kb ("we tried X, then Y") → only the current truth.
- prose, tables of prose, copies of vault notes, copies of code.
- a fix without evidence before and after.
- batching kb updates to "later".
- widening scope inside a poke (name it, add to open.md, ask).
