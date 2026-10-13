---
name: arc
description: ARC (Agent Recall Cache) keeps a tiny AI-only knowledge base (kb) per big feature at `.context/kb/<feature>/`, so every new session starts fast, reuses decisions, and does not repeat known traps. Use when the user says "arc" or "/arc", or "stick and poke" / "poke" (old name); asks to init or set up a kb for a feature; plans a big feature; or continues a feature that already has a kb with small requests (bugs, features, tweaks). Inside such a feature it also covers "bug hunt", "ship" / "make it merge ready", and "end of chat". Not for one-off tasks without a kb.
---

# ARC: Agent Recall Cache

A small, budgeted memory for one big feature, written by agents for agents: pointers into the code, the owner's decisions, known traps, the current state. It is an aid, not a process. Repo instructions (CLAUDE.md, AGENTS.md, CONTRIBUTING, …), the harness, and the user always win over this skill.

## commands

| the user says | do |
|---|---|
| `/arc init <feature> [purpose]`, "set up a kb for `<feature>`" | **init** below |
| `/arc <feature>`, "continue `<feature>`", "stick and poke on `<feature>`", or sends pokes | `references/loop.md` |
| `/arc plan <feature>`, "plan `<feature>`", "first build", "wireframe" | `references/plan.md` |
| `/arc hunt [feature]`, "bug hunt" | `references/hunt.md` |
| `/arc ship`, "ship", "push", "make it merge ready" | `references/ship.md` |
| `/arc end`, "end of chat", "we end this chat" | `references/end.md` |
| `/arc check`, kb looks big or stale | `sh <this skill's dir>/scripts/check.sh [feature]`, fix what it reports |
| writing or condensing kb lines | `references/kb-format.md` |

`/arc` args: a first word of init, plan, hunt, ship, end or check is the command; anything else is the feature. Bare `/arc` = continue the current feature.

Generic words ("ship", "push", "bug hunt", "end of chat") take this skill only when the user named it or a kb for the current work exists. Else do the plain task and leave `.context/` alone.

Old kbs (made as "stick-and-poke") work as they are; their pointer `references/stick-and-poke.md` is now `references/loop.md`.

Which feature: the one named → else the only dir in `.context/kb/` → else the kb whose state.md branch is the current git branch → else ask.

## init `<feature>`
1. `sh <this skill's dir>/scripts/init.sh <feature> "<one-line purpose>"` from anywhere in the repo (writes at the git root, never overwrites, keeps `.context/` out of git). A kb from another checkout: add `--from <path to kb dir>`.
2. Fill it from evidence, not memory (`references/kb-format.md`). Spend minutes, not an hour; `(unverified)` is fine.
   - INDEX: code roots, committed docs to link (never copy).
   - state: branch, PR, start commands, ports, test data ids, what is already red (failing tests/lint before any change).
   - rules: repo instructions that matter here as R-lines, the owner's rules, the plan's decisions as D-lines.
   - map: the feature's files grouped by the repo's own layers; 1-3 closest existing features as `reuse:` lines; check each path exists.
   - howto: commands from the repo, never guessed: CI config = ship gates; package scripts / Makefile / pyproject / Cargo.toml / go.mod = start, test, lint; run each per-poke command once.
   - open: milestones (F), known bugs (B), questions (Q).
3. Other files already in `.context/`: list them, ask before moving anything (other tools own files there).
4. Report the tree and the start prompt: `/arc <feature>`.

## light by default
- Ceremony scales with the poke: tiny (copy, style, rename) = change, check, commit; normal = the loop; large = a 3-line plan, wait for "go". `references/loop.md` has the sizes.
- The kb never blocks work: a missing or wrong line → fix it (≤ 5 lines) and go on. Never stop a poke to groom the kb.
- Use the harness's own plan mode, todo list, subagents and permissions. Do not copy the kb into CLAUDE.md or harness memory, or the other way round; the kb is for this feature only.
- Token budget: start reads INDEX, state, rules (≈ 150 lines). Others on demand. Never read `_archive/` or `scratch/`.

## core rules
- Truth = code. kb = pointers, decisions, traps, state. Check state.md against `git status` / `git log -1` before trusting it.
- Write the kb per poke, not at the end: chats die without warning.
- One fact, one line, one place. Current truth only: no history, no prose, no copies of code or docs. Stay inside the budgets.
- Never lose knowledge: condensing keeps every R-line, D-line and still-true trap. An existing kb is never rewritten wholesale unless the owner asks.
- Files: new proof, screenshots, logs and one-off probes go to `.context/scratch/`; new reusable scripts to `.context/tools/`.
- Never delete or move files outside `.context/kb/` on your own, in any mode. Old files may be needed by tools, kb lines or other tools in the workspace. Cleanup only when the owner asks, after showing the list.
- The kb is gitignored and per checkout: worktrees and subagents get the absolute kb path; only the lead agent writes it.
