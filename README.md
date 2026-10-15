# ARC: Agent Recall Cache

A skill for building **big features** across many chats, for Claude Code and Codex. ARC gives the AI a small, budgeted knowledge base (kb) for one feature, so each new chat starts in a minute instead of ten, and the AI does not redo what you already rejected or re-debug a trap it already solved.

It is an extra, not a process. Your repo's CLAUDE.md or AGENTS.md, your harness (plan mode, todos, permissions, memory) and you always win.

## When to use it

| use ARC | skip ARC |
|---|---|
| a feature that spans days and several chats | a one-off fix or a small PR |
| many small requests ("pokes") on the same feature | work that fits in one chat |
| decisions you do not want to repeat | |

## Install

Claude Code:

```sh
git clone https://github.com/philippgerger/arc.git ~/.claude/skills/arc
```

Codex: the same folder under `~/.codex/skills/arc` (clone again, or symlink the Claude Code folder). Codex calls it with `$arc`.

Update with `git -C ~/.claude/skills/arc pull`. Old name? Rename the folder `~/.claude/skills/stick-and-poke` to `~/.claude/skills/arc`. Existing kbs keep working.

## Commands

| type | what happens |
|---|---|
| `/arc init <feature> "<purpose>"` | creates `.context/kb/<feature>/` and fills it from the repo (code map, commands, rules) |
| `/arc plan <feature>: <goal>` | plans with the largest model, writes decisions and milestones into the kb, no code |
| `/arc <feature>` | starts or continues a chat on the feature; then just send your pokes |
| `/arc hunt` | bug hunt over the feature (agent team if your harness has one) |
| `/arc ship` | rebase or merge base, run your CI gates, scope review, push, PR body from the kb |
| `/arc end` | writes what is left into the kb, gives you the next-chat prompt and a model suggestion |
| `/arc check` | read-only kb health check (budgets, dead paths, ids, stale dates, scratch size) |

Plain phrases work too ("continue checkout-v2", "bug hunt", "end of chat"). Once a chat works on a feature with a kb, every later message is a poke; you do not have to say "arc" again.

## A typical feature

```text
chat 1   /arc plan checkout-v2: one-page checkout with saved cards, behind flag
chat 2   /arc checkout-v2      → "the card form jumps on error", "add Apple Pay button", …
         /arc end              → copy the next-chat prompt
chat 3   /arc checkout-v2      → more pokes …
chat 4   /arc hunt checkout-v2 → pick bugs → fixed one commit each
chat 5   /arc ship
```

Each poke: the AI triages it (tiny / normal / large), finds the code via the map, names the existing part it copies, checks before and after, makes one commit, and writes up to 5 lines into the kb. Large pokes get a 3-line plan and wait for your "go". The AI builds what you asked and nothing more; extras it sees go to the open list.

## What the kb looks like

```
.context/                 gitignored, local to this checkout
  kb/<feature>/
    INDEX.md   (20)   purpose, code roots, docs
    state.md   (40)   branch, PR, ticket, dev setup, test data, blockers
    rules.md   (60)   R standing rules · D your decisions (incl. rejected options)
    map.md    (120)   file → job → identifiers, reuse targets, flows
    traps.md   (40)   symptom → cause → fix
    howto.md   (60)   start, probe, per-poke checks, CI gates, hunt areas
    open.md    (40)   B bugs · F features · Q questions · P parked
  tools/              reusable scripts (probes, seeds)
  scratch/            proof, logs, probes (kept; only cleaned when you ask)
```

Numbers are line budgets. A new chat reads INDEX, state, rules and open (about 160 lines); the rest loads when a poke needs it. Lines hold current truth only: no history, no prose, no copies of code. When a kb line and the code disagree, the code wins and the line gets fixed.

## FAQ

**Is the kb committed?** No. It is AI working memory, kept out of git via `.git/info/exclude` (your `.gitignore` is not touched). Lasting knowledge goes into your real docs at ship time.

**New worktree or checkout?** The kb lives in one checkout. Copy it over: `sh ~/.claude/skills/arc/scripts/init.sh <feature> --from <old checkout>/.context/kb/<feature>`.

**Does it delete files?** No. Outside its own kb notes, ARC never deletes or moves files in `.context/` (scratch included). It only cleans up when you ask, and shows the list first. `/arc check` only reads.

**Does it commit or push on its own?** One local commit per poke by default (change rule R2 in `rules.md` if you do not want that). It pushes only when you say so and never merges.

**My repo has its own gates, review agents, docs or tickets.** They stay. The kb records which of them apply to the feature as one-line pointers, lists the gate commands in howto.md, and keeps the PR and ticket in state.md. ARC adds no gate or tracker of its own.

**Does it fight my CLAUDE.md or harness memory?** No. Repo instructions win. Harness memory may keep one pointer to the kb; the feature knowledge stays in the kb.

**Other harnesses?** The skill is plain Markdown + POSIX `sh`. Any agent that can read a skill folder can follow it.

## Why "ARC"

**A**gent **R**ecall **C**ache: a small, fast memory the agent recalls at the start of each chat. The code is the truth; the cache only points into it. It also covers the arc of a feature: plan → build → poke → hunt → ship.

## Developing the skill

Read `dev/kb/INDEX.md`. The review of v3 with its evidence, research and every keep / change / cut decision is in `dev/kb/`. Changes: `CHANGELOG.md`.
