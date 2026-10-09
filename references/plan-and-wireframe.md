# plan and wireframe (steps 1-2)

## 1 plan (big model, one chat)
> Plan the feature `<feature>`: `<goal in 2 lines>`. Read CLAUDE.md/AGENTS.md and the repo docs for it. Output: (a) a plan with milestones, contract changes, files per layer, success checks, open questions, a recommendation per close call; (b) a kb seed in `.context/kb/<feature>/` with `scripts/init.sh <feature>` of the stick-and-poke skill, filled per `references/kb-format.md` (rules.md D-lines = the plan's decisions, open.md = milestones as F-lines, map.md = planned files). Ask me the open questions at the end. No code.

## 2 wireframe (agent team)
> Use a workflow. Build the first working version of `<feature>` from `.context/kb/<feature>/` (INDEX, rules, map, open). Grade: `<prototype|production>` behind flag `<flag>`. One agent per layer/milestone in isolated worktrees, then one agent integrates. Each agent: smallest working path, tsc + lint + one probe, one commit. Integrator: merge to the feature branch, run the repo gates (kb howto.md), update the kb (map.md real files, state.md, traps.md, open.md: done milestones out, gaps in). Report what works, what is stubbed, what is next. Then hand over to `references/stick-and-poke.md`.

Rules for both: decisions go to rules.md as D-lines the moment they are made; nothing lives only in chat.
