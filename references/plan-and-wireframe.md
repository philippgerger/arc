# plan and wireframe

## plan (largest model, one chat)
> Plan the feature `<feature>`: `<goal in 2 lines>`. Read the repo instructions and docs for it. Output: (a) a plan with milestones, contract changes, files per layer, success checks, open questions, a recommendation per close call; (b) a kb seed via init of the stick-and-poke skill, filled per `references/kb-format.md` (rules.md D-lines = the plan's decisions, open.md = milestones as F-lines, map.md = planned files marked `(planned)`). Ask me the open questions at the end. No code.

## wireframe (agent team)
> Use the stick-and-poke skill: wireframe `<feature>` from `.context/kb/<feature>/` (INDEX, rules, map, open). Grade: `<prototype|production>`, behind flag `<flag>` if the repo has flags.

- Split by layer/milestone only where parts touch different files; else one agent builds it in order (cheaper, no merge pain).
- Parallel agents in isolated worktrees: give each the absolute kb path (worktrees have no `.context/`) and its milestone; each builds the smallest working path, runs howto.md § per poke + one probe, makes one commit, writes no kb.
- One integrator merges to the feature branch, runs the repo gates (howto.md § ship), then updates the kb: map.md real files (drop `(planned)`), state.md, traps.md, open.md (done milestones out, gaps in).
- Report what works, what is stubbed, what is next. Then hand over to `references/stick-and-poke.md`.

Rules for both: decisions go to rules.md as D-lines the moment they are made; nothing lives only in chat.
