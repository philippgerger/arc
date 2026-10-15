# loop (the owner pokes, you stick it in)

The work after the plan: the owner sends pokes (bug, feature, tweak, question), you do each one, the kb learns.

## start of session (≤ 2 min)
1. Read `.context/kb/<feature>/` INDEX, state, rules, open. The kb is small; read map, traps, howto too when the first poke needs them.
2. Check state.md against reality: branch, `git status`, `git log -1`, dev setup. Fix lines that lie. Uncommitted changes you did not make → ask before touching them.
3. Report in ≤ 5 lines: branch and PR, what is next per open.md, blockers, the dev setup state. Start the dev setup if the next poke needs it (howto.md § start). Then take the first poke.

## one poke (a message with 5 items = 5 pokes)
1. TRIAGE: kind B/F/T/Q, size, and one observable success check in the owner's words ("export of 2 pages gives 2 files").
   - Q: answer from code, not memory. kb delta only for a fact worth keeping.
   - tiny (copy, style, rename, one obvious line): change → per-poke check → commit. Skip EVIDENCE BEFORE and KB DELTA unless you learned something.
   - normal: all steps.
   - large (new data model, new dependency, > ~5 files, contract change): 3-line plan + recommendation, wait for "go". Use the harness plan mode if it has one.
2. LOCATE: map.md → files. Miss → search → add the line to map.md. Before any new UI or logic, name the existing part you copy (map.md `reuse:`), or why none fits. New code that has a sibling in the product is the costliest mistake after a repeated rejection.
3. EVIDENCE BEFORE: read traps.md, then see the current behavior with the probe in howto.md (UI, CLI run, request, or a failing test). A bug: find the cause at file:line before you fix it.
4. CHANGE: the smallest change that meets the check; obey rules.md. Shared code touched → note its other callers and probe one of them.
5. EVIDENCE AFTER: howto.md § per poke + the same probe. No "works" without fresh output from this change. Proof (screenshot, output, test name) goes to `.context/scratch/`.
6. COMMIT: one commit per poke in the repo's style, unless rules.md says otherwise. Push only per rules.md.
7. KB DELTA (≤ 5 lines, edit in place, right after the commit):
   - new or renamed file, key identifier → map.md
   - the owner decided or corrected something → rules.md `D<n>` (their intent, short; `· rejected: <option>` when they turned one down)
   - a trap cost time → traps.md (symptom → cause → fix)
   - done → delete from open.md; found → add to open.md
   - branch, PR, ticket, dev setup, test data changed → state.md
8. REPORT: what changed, check met or not, the proof, flags the repo's rules ask for, and anything you built or saw beyond the ask. Short.

## during the session
- a file feels long, or before ship and at end: `sh <skill dir>/scripts/check.sh <feature>`; fix findings in lines you touched (`references/end.md`, the check step).
- scope grows inside a poke → stop, name it, add it to open.md, ask.
- many open bugs or before ship: `references/hunt.md`. Merge ready: `references/ship.md`. Session end: `references/end.md`.
