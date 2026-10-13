verified: 2026-10-13 · G goal · P owner preference · D decision (· rejected: …) · Q open question (recommendation first). Never renumber.

## goals
- G1 skill must work on any existing app repo (any stack, any OS, any harness), not only the owner's setup
- G2 it should be the baseline skill for building a new feature inside an existing product
- G3 "make it amazing": high value per line; improve critically, do not pile ideas on top

## owner preferences
- P1 discuss before building big changes; "don't overwash" = short, conversational answers in discussions
- P2 wants everything gathered kept in files, not only in chat (this kb)
- P3 likes tables that list every idea with a verdict
- P4 work on a branch; no PR unless asked

## decisions
- D1 kb stays small and budgeted; value comes from kinds of knowledge, not size · rejected: bigger budgets, transcripts, embeddings
- D2 modes stay at 7, no new behaviors · rejected: dashboards, extra modes, per-step commands, `remember` command
- D3 v1 fixes = fixes only, no new features (commit 5c8c94f)
- D4 roadmap lives in ROADMAP.md at repo root, never referenced by SKILL.md
- D5 dev kb (this folder) is committed, not in `.context/` · rejected: `.context/` (gitignored + container is ephemeral → lost)
- D6 every v2 idea must prevent one named cost C1–C10 (ROADMAP.md) or it is cut
- D7 research gives ideas only, own wording (resolves Q4) · do not copy from research: 3 spec docs per feature (Kiro/Spec Kit), personas (BMAD), test-first everywhere, 2–5 min task plans (Superpowers), progress log (Anthropic) · reason: heavy or history
- D8 v2 does not merge before phase 3 evals pass
- D9 name `arc` = Agent Recall Cache; kb path stays `.context/kb/` so old kbs keep working; "stick and poke" stays a trigger · rejected: new kb path
- D10 light by default (owner brief 2026-10-13: tiny kb, never hold the AI down, never fight the harness): ceremony scales with poke size; kb never blocks a poke; harness plan mode/todos/memory used as they are · rejected: per-~5-pokes scope review subagent (token cost), model-setup blocks at end
- D11 commands `/arc init|plan|<feature>|hunt|ship|end|check`; phrases still work (resolves Q5 without `status`)
- D12 hygiene from the bcp example: proof → scratch/, reused data → tools/data/, tools never read scratch/, ids fixed per file, lines ≤ ~200 chars, end cleans scratch
- D13 `scripts/check.sh` read-only, advisory (exit 1 on findings) instead of more text rules · resolves the kb-check.sh row of ROADMAP
- D14 cut from v2: checks.json/EARS, I-lines file, `_repo/` shared layer, cold-start test each end · reason: weight per session > value; R-lines and harness memory cover most of it

## open questions (recommendation first)
- Q3 precedents (`reuse:` lines): agent picks, owner vetoes (built this way) · or agent asks first
- Q7 rename the GitHub repo to `arc` · or keep `stick-and-poke` (install path is `~/.claude/skills/arc` either way)
