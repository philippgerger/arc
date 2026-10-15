---
name: arc
description: ARC (Agent Recall Cache) keeps a small knowledge base (kb) per big feature at `.context/kb/<feature>/`, written by agents for agents, so each new session starts fast, keeps the owner's decisions, and does not repeat known traps. Use when the user says "arc", "/arc" or "$arc" (old names "stick and poke", "poke" count too); asks to init a kb for a feature; plans a big feature; continues a feature that has a kb (bugs, features, tweaks, questions); or when `.context/kb/` exists in the repo and the request is work on that feature. Inside such a feature it also covers "bug hunt", "ship" / "make it merge ready", and "end of chat". Not for a one-off task in a repo without a kb.
---

# ARC: Agent Recall Cache

A small, budgeted memory for one big feature: pointers into the code, the owner's decisions, known traps, the current state. An aid, not a process: repo instructions (CLAUDE.md, AGENTS.md, …), the harness and the user always win.

## commands

`/arc` (Claude Code), `$arc` (Codex), or the plain words.

| the user says | do |
|---|---|
| `/arc init <feature> [purpose]`, "set up a kb for `<feature>`" | **init** below |
| `/arc <feature>`, "continue `<feature>`", or any request on a feature with a kb | `references/loop.md` |
| `/arc plan <feature>: <goal>`, "plan `<feature>`", "first build" | `references/plan.md` |
| `/arc hunt [feature]`, "bug hunt" | `references/hunt.md` |
| `/arc ship`, "ship", "push", "make it merge ready" | `references/ship.md` |
| `/arc end`, "end of chat" | `references/end.md` |
| `/arc check`, kb looks big or stale | `sh <this skill's dir>/scripts/check.sh [feature]`, fix what it reports |
| writing or condensing kb lines | `references/kb-format.md` |

First word init, plan, hunt, ship, end or check = the command; anything else = the feature. Bare `/arc` = continue the current feature. Which feature: the one named → else the only dir in `.context/kb/` → else the kb whose state.md branch is the current branch → else ask.

Generic words ("ship", "push", "bug hunt", "end of chat") take this skill only when a kb for the current work exists or the user named the skill; else do the plain task and leave `.context/` alone. Old kbs made as "stick-and-poke" work as they are; a kb line that points to `references/stick-and-poke.md` means `references/loop.md`.

## init `<feature>`

1. `sh <this skill's dir>/scripts/init.sh <feature> "<one-line purpose>"` from anywhere in the repo: writes at the git root, never overwrites, keeps `.context/` out of git. A kb from another checkout: `--from <path to kb dir>`.
2. Fill it from evidence, not memory, in minutes (`references/kb-format.md`): commands from CI config and build files, run once or marked `(unverified)`; what is already red before any change; 1 to 3 closest existing features as `reuse:` lines; every path checked.
3. Other files already in `.context/`: list them, ask before you move anything (other tools own files there).
4. Build no code during init, even when the purpose names a script. Report the tree and the start prompt: `/arc <feature>`.

## while a kb is in use

- Every later message about this feature in the session is a poke; nobody has to say "arc" again. A request on another feature or a one-off fix is not. Write the kb delta right after each poke, not at the end: chats die without warning.
- Truth = code. kb = pointers, decisions, traps, state. A kb line and the code disagree → the code is right: fix the line, not the code. Check state.md against `git status` and `git log -1` before you trust it.
- The kb never blocks work: a missing or wrong line → fix it (≤ 5 lines), go on.
- Ceremony scales with the poke: tiny (copy, style, rename) = change, check, commit; normal = the loop; large = a 3-line plan, wait for "go". A poke covers what the owner asked and nothing more; an extra you see → one line in open.md, not code.
- Use the harness's plan mode, todos, subagents, permissions and memory as they are. Harness memory may hold one pointer to the kb; feature knowledge lives in the kb only.
- One fact, one line, one place, current truth only. Condensing keeps every R-line, every D-line with its `rejected:`, and every trap that is still true. Never rewrite an existing kb wholesale unless the owner asks.
- New proof, screenshots, logs and probes go to `.context/scratch/`; reusable scripts to `.context/tools/`. Never delete or move files outside `.context/kb/` on your own, in any mode; cleanup only on the owner's ask, list first.
- The kb is gitignored and per checkout: worktrees and subagents get the absolute kb path; only the lead agent writes it.

## with a repo workflow or harness

A repo with its own gates, review agents, docs or tickets keeps them. The kb records which apply to this feature: one R-line each with a pointer, never a copy; howto.md § ship lists the gate commands; state.md holds the PR and the ticket. ARC adds no gate, doc system or tracker of its own; lasting system knowledge goes to the repo's committed docs at ship time.
