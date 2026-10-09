---
name: stick-and-poke
description: Feature workflow with an AI-only knowledge base per feature at `.context/kb/<feature>/` in the repo/workspace. Use when the user says "stick and poke", "stick & poke", or "poke"; asks to init / set up a kb or work environment for a feature; plans or wireframes a big feature; or continues a feature that already has a kb by sending small requests (bugs, features, tweaks). Inside such a feature it also covers "bug hunt", "ship" / "make it merge ready", and "end of chat". Covers init, the poke loop with kb deltas, bug hunt, ship, end of chat, plan and wireframe.
---

# Stick & Poke

Life cycle of a big feature: **plan** → **wireframe** → **stick & poke** (loop: the owner pokes, you stick it in) → **bug hunt** → **ship** → **distill**. Every step reads and writes one memory: the kb at `.context/kb/<feature>/` (AI-only, condensed, never committed).

Repo instructions (CLAUDE.md, AGENTS.md, CONTRIBUTING, etc.) always win over this skill. The kb `rules.md` holds the owner's rules for this feature.

## pick the mode

| the user says | do |
|---|---|
| "init / set up kb / work environment for `<feature>`" | **init** below |
| "stick and poke on `<feature>`", continues a feature, or sends pokes | read `references/stick-and-poke.md`, run the loop |
| "bug hunt", "test everything" | read `references/bughunt.md` |
| "ship", "push", "make it merge ready" | read `references/ship.md` |
| "end of chat", "we end this chat" | read `references/end-of-chat.md` |
| "plan `<feature>`", "wireframe" | read `references/plan-and-wireframe.md` |
| writing or condensing kb files | read `references/kb-format.md` |

Generic words ("ship", "push", "bug hunt", "end of chat") take this skill only when the user named it or a kb for the current work exists. Otherwise do the plain task and leave `.context/` alone.

Which feature: the one the user named → else the only dir in `.context/kb/` → else the kb whose state.md branch is the current git branch → else ask.

## init `<feature>`
1. `sh <this skill's dir>/scripts/init.sh <feature> "<one-line purpose>"` (from any dir inside the repo; it writes at the git root). It never overwrites a kb, and keeps `.context/` out of git via `.git/info/exclude` when no ignore rule covers it.
2. Fill the kb from evidence, not memory (format: `references/kb-format.md`):
   - INDEX: code roots, committed docs to link (never copy).
   - state: branch, PR, start commands, ports, flags, test data ids, blockers.
   - rules: the repo instructions that matter here as R-lines, the owner's rules, the plan's decisions as D-lines.
   - map: the files of the feature grouped by the repo's own layers (`file → job → identifiers`); check each path exists.
   - howto: commands taken from the repo, never guessed. Sources: CI config (`.github/workflows`, `.gitlab-ci.yml`, …) = the ship gates; package scripts / Makefile / justfile / pyproject / Cargo.toml / go.mod = start, test, lint, typecheck; README = setup. Run each per-poke command once; mark the ones not run `(unverified)`.
   - open: milestones, known bugs, questions.
3. Other material already in `.context/` (old handoffs, screenshots, scripts): list it and ask before moving anything; other tools may own files there. Agreed → `.context/_archive/<date>/`, never delete; reusable scripts → `.context/tools/`, tested.
4. Report the tree and the start prompt: "Use the stick-and-poke skill on `<feature>`."

## core rules (all modes)
- Start reads: INDEX, state, rules only. Others on demand. Never `_archive/`.
- Check state.md against reality (`git status`, `git log -1`, the dev setup) before trusting it.
- The kb is gitignored and per checkout: a new git worktree or clone does not have it. Agents working elsewhere read it by absolute path; only one agent writes it.
- Every poke follows `references/stick-and-poke.md`: evidence before and after, one commit, a kb delta in place.
- kb files hold current truth only: no history, no prose, no copies of code or committed docs; stay inside line budgets.
