---
name: stick-and-poke
description: Philipp's feature workflow with an AI-only knowledge base per feature in the workspace `.context/kb/<feature>/`. Use when the user says "stick and poke", "stick & poke", "poke", starts or continues work on a big feature by small requests (bugs, features, tweaks), asks to set up or init a kb / work environment for a feature, asks for a bug hunt with an agent team, says "ship", "make it merge ready", or "end of chat" / "we end this chat", or plans a big feature (plan, wireframe). Covers init, the poke loop with kb deltas, bug hunt, ship, end of chat, plan and wireframe.
---

# Stick & Poke

Life cycle of a big feature: **plan** (big model) → **wireframe** (agent team) → **stick & poke** (loop: the owner pokes, you stick it in) → **bug hunt** (agent team) → **ship** → **distill**. Every step reads and writes one memory: the kb at `.context/kb/<feature>/` (AI-only, condensed, gitignored).

Repo instructions (CLAUDE.md, AGENTS.md) always win over this skill. The kb `rules.md` holds the owner's rules for this feature.

## pick the mode

| the user says | do |
|---|---|
| "init / set up kb / work environment for `<feature>`" | **init** below |
| "stick and poke on `<feature>`", continues a feature, or sends pokes | read `references/stick-and-poke.md`, run the loop |
| "bug hunt", "test everything" | read `references/bughunt.md` (needs the Workflow tool: "use a workflow") |
| "ship", "push", "check", "make it merge ready" | read `references/ship.md` |
| "end of chat", "we end this chat" | read `references/end-of-chat.md` |
| "plan `<feature>`", "wireframe" | read `references/plan-and-wireframe.md` |
| writing or condensing kb files | read `references/kb-format.md` |

No feature name given → use the one in `.context/README.md`; none there → ask.

## init `<feature>`
1. From the repo root: `zsh ~/.claude/skills/stick-and-poke/scripts/init.sh <feature> "<one-line purpose>"`. It never overwrites an existing kb.
2. Fill the kb from evidence, not memory (format: `references/kb-format.md`):
   - INDEX: code roots, committed docs to link (never copy).
   - state: branch, PR, start commands, ports, flags, test data ids, blockers.
   - rules: the repo instructions that matter here as R-lines, the owner's rules, the plan's decisions as D-lines.
   - map: the files of the feature by layer (`file → job → identifiers`); check each path exists.
   - howto: start, probe, per poke, ship gates, hunt areas.
   - open: milestones, known bugs, questions.
3. Existing material in `.context` (old handoffs, screenshots, one-off scripts) → move to `.context/_archive/<date>/`, never delete; reusable scripts → `.context/tools/` with fixed paths, tested.
4. Report the tree and the start prompt: "Use the stick-and-poke skill on `<feature>`."

## core rules (all modes)
- Start reads: INDEX, state, rules only (≤ ~200 lines). Others on demand. Never `_archive/`.
- Check state.md against reality (`git log -1`, running setup) before trusting it.
- One poke = triage → locate → evidence before → change → evidence after → commit → kb delta (≤ 5 lines, in place) → report.
- Owner corrections become D-lines at once. Costly tool quirks become trap lines at once.
- kb files hold current truth only: no history, no prose, no copies of code or committed docs; stay inside line budgets.
