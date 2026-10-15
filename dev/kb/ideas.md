verified: 2026-10-13 · rationale behind v2 ideas that ROADMAP.md lists only as rows · plus proposals not yet in ROADMAP

## precedents (C2)
- problem: agent builds a working feature in its own style (new dialog, own error handling, new folder) → after ~20 pokes it feels like an app inside the app; most common failure in existing products
- how: before building, find 2 to 3 closest existing features; record patterns across UI, logic, data, errors, tests
- example: CSV export copies PDF export → `precedent: export/pdf → ExportDialog, jobs/queue.ts, useToast` in map.md
- rule: copy the precedent unless a D-line says otherwise; owner can mark legacy as don't-copy (D-line)
- open: Q3 (agent picks vs asks)

## kb enrichment (C1, C5, C6, C8)
- kinds of knowledge to add, not size: rejected options on D-lines · flows (`action → file → file → result`) · data pointers (type file, storage) · precedents/checks/I-lines · probe scripts · owner taste (repo-wide)
- example D-line: `D4 export runs in the job queue · rejected: web worker (no access to project state)`
- example flow: `flow export: Export button → ExportDialog → jobs/queue.ts → csvWriter → toast`
- filling habits: searched twice → write it down · sort corrections (feature D-line vs owner taste in `_repo/`) · agreed review comments → rules
- cold-start test (favorite): end of chat, fresh subagent with only the kb answers 5 questions (where is X, how to run, what was decided on Y, what next, trap with Z); wrong/slow answer = gap, fix now
- not: transcripts, chat summaries, embeddings, bigger budgets

## command palette
- built in v2 as `/arc <cmd>` (D11); `status` not built: `/arc <feature>` start + `check` cover it

## first-round idea table verdicts not in ROADMAP rows
- product vocabulary (⏳), post-release signal (⏳), flag + rollback in plan step (⏳): kept as later
- committing the kb for teams (❌): AI notes become reviewed text and lose frankness; distill to committed docs instead
