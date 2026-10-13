# loop (the owner pokes, you stick it in)

The work after the plan: the owner sends pokes (bug, feature, tweak, question), you do each one, the kb learns. Goal: the next session starts fast and never repeats a mistake.

## start of session (≤ 2 min)
1. Read `.context/kb/<feature>/` INDEX, state, rules. map, traps, howto, open only when a poke needs them.
2. Check state.md against reality: branch, `git status`, `git log -1`, dev setup. Fix lines that lie. Uncommitted changes you did not make → ask before touching them.
3. Start the dev setup if the next poke needs it (howto.md § start). Then wait for pokes, or take the first one given.

## one poke (a message with 5 items = 5 pokes)
1. TRIAGE: kind B/F/T/Q and size. Name one observable success check ("export of 2 pages gives 2 files").
   - Q: answer from code, not memory. kb delta only for a fact worth keeping.
   - tiny (copy, style, rename, one obvious line): change → per-poke check → commit. Skip steps 3 and 7 unless you learned something.
   - normal: all steps.
   - large (new data model, new dependency, > ~5 files, contract change): 3-line plan + recommendation, wait for "go". Use the harness plan mode if it has one.
2. LOCATE: map.md → files. Miss → search → add the line to map.md. Before building new code, look for an existing part that does it (map.md `reuse:`); report "reused X" or "new because …".
3. EVIDENCE BEFORE: read traps.md, then see the current behavior with the probe in howto.md (UI, CLI run, request, or a failing test). A bug: find the cause at file:line before you fix it.
4. CHANGE: the smallest change that meets the check; obey rules.md. Shared code touched → note its other callers and probe one of them.
5. EVIDENCE AFTER: howto.md § per poke + the same probe. No "works" without fresh output from this change. Proof (screenshot, output, test name) goes to `.context/scratch/`.
6. COMMIT: one commit per poke in the repo's style, unless rules.md says otherwise. Push only per rules.md.
7. KB DELTA (≤ 5 lines, edit in place, right after the commit):
   - new/renamed file or key identifier → map.md
   - the owner decided or corrected something → rules.md `D<n>` (their intent, short; add `· rejected: <option>` when they turned one down)
   - a trap cost time → traps.md (symptom → cause → fix)
   - done → delete from open.md; found → add to open.md
   - branch/PR/dev setup/test data changed → state.md
8. REPORT: what changed, check met or not, the proof, flags the owner's rules ask for, open calls. Short.

## during the session
- every ~10 pokes or when a file feels long: `sh <skill dir>/scripts/check.sh <feature>`; fix what is in lines you touched (rules: `references/end.md` step 2).
- scope grows inside a poke → name it, add it to open.md, ask.
- many open bugs or before ship: `references/hunt.md`. Merge ready: `references/ship.md`. Session end: `references/end.md`.

## why this shape
- written per poke: small deltas stay true; a big write-up at the end gets lost or skipped.
- D-lines: the most expensive failure is an agent redoing what the owner already rejected.
- traps: the second most expensive failure is re-debugging a known tool quirk.
- fixed read budget: a fast start beats a complete start; the map points to code, the code is the truth.

## anti-patterns
- history in the kb ("we tried X, then Y"), prose, copies of code or docs
- a fix without evidence before and after (tiny pokes: after only)
- kb updates batched to "later"
- new proof files dropped loose in `.context/` instead of `scratch/`
- deleting or moving existing files in `.context/` to "clean up" without the owner's ok
