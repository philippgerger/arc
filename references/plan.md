# plan and first build

## plan (largest model, one session, no code)
Prompt: `/arc plan <feature>: <goal in 2 lines>`

1. Use the harness plan mode if it has one. Read the repo instructions and the docs for the area.
2. Find 1 to 3 existing features that are closest; their patterns are the default (UI, errors, data, tests). Owner says one is legacy → D-line "do not copy X".
3. Output to the owner: milestones, contract and data changes, files per layer, success checks, open questions, a recommendation per close call.
4. Output to the kb (init first if it does not exist): D-lines = the plan's decisions (with rejected options), open.md = milestones as F-lines in order with their success checks, map.md = planned files marked `(planned)` + `reuse:` lines.
5. Ask the open questions at the end. Answers → D-lines at once; nothing lives only in chat.

## first build (optional, agent team)
Prompt: `/arc plan <feature>: first build` · add the repo's work grade if it has one, and the flag if the repo uses feature flags.

- Split by milestone only where parts touch different files; else one agent builds in order (cheaper, no merge pain).
- Parallel agents in isolated worktrees: each gets the absolute kb path and its milestone; builds the smallest working path, runs howto.md § per poke + one probe, makes one commit, writes no kb.
- One integrator merges into the feature branch, runs howto.md § ship, then updates the kb: map.md real files (drop `(planned)`), state.md, traps.md, open.md (done milestones out, gaps in).
- Report what works, what is stubbed, what is next. Then continue with `references/loop.md`.
