verified: 2026-10-14 · G goal · P owner preference · D decision (· rejected: …) · Q open question (recommendation first). Never renumber.

## goals
- G1 skill must work on any existing app repo (any stack, any OS, any harness), not only the owner's setup
- G2 it should be the baseline skill for building a new feature inside an existing product
- G3 "make it amazing": high value per line; improve critically, do not pile ideas on top
- G4 company-wide use at WILD (2026-10-14): any WILD repo, with or without a vault, a harness or Conductor; Claude Code and Codex; in a harness repo it uses the gates, docs and tickets and copies none of their rules

## owner preferences
- P1 discuss before building big changes; "don't overwash" = short, conversational answers in discussions
- P2 wants everything gathered kept in files, not only in chat (this kb)
- P3 likes tables that list every idea with a verdict
- P4 work on a branch; no PR unless asked; the owner merges (2026-10-14: PR yes, merge never)
- P5 never edit the installed skill in place (running sessions load it live); work in a separate worktree outside `/tmp` (2026-10-14)
- P6 no em dashes; plain, simple English in the skill text (2026-10-14)

## decisions
- D1 kb stays small and budgeted; value comes from kinds of knowledge, not size · rejected: bigger budgets, transcripts, embeddings
- D2 modes stay at 7, no new behaviors · rejected: dashboards, extra modes, per-step commands, `remember` command
- D3 v1 fixes = fixes only, no new features (commit 5c8c94f)
- D4 roadmap lives in ROADMAP.md at repo root, never referenced by SKILL.md
- D5 dev kb (this folder) is committed, not in `.context/` · rejected: `.context/` (gitignored + container is ephemeral → lost)
- D6 every idea must prevent one named cost C1 to C11 (ROADMAP.md) or it is cut
- D7 research gives ideas only, own wording · do not copy from research: 3 spec docs per feature (Kiro/Spec Kit), personas (BMAD), test-first everywhere, 2 to 5 min task plans (Superpowers), progress log (Anthropic) · reason: heavy or history
- D8 a version does not merge before its evals pass (v3: evidence.md § evals)
- D9 name `arc` = Agent Recall Cache; kb path stays `.context/kb/` so old kbs keep working; "stick and poke" stays a trigger · rejected: new kb path
- D10 light by default (owner brief 2026-10-13: tiny kb, never hold the AI down, never fight the harness): ceremony scales with poke size; kb never blocks a poke; harness plan mode/todos/memory used as they are · rejected: per-~5-pokes scope review subagent (token cost), model-setup blocks at end
- D11 commands `/arc init|plan|<feature>|hunt|ship|end|check`; phrases still work; `$arc` in Codex (v3) · rejected: `status` command (`/arc <feature>` start reports the state)
- D12 hygiene from the bcp example: proof → scratch/, reused data → tools/data/, tools never read scratch/, ids fixed per file, lines ≤ ~200 chars, end cleans scratch
- D13 `scripts/check.sh` read-only, advisory (exit 1 on findings) instead of more text rules; new hygiene checks go there, never as more skill text
- D14 cut from v2: checks.json/EARS, I-lines file, `_repo/` shared layer, cold-start test each end · reason: weight per session > value; R-lines and harness memory cover most of it
- D15 (v3) the kb format does not change; an existing kb must pass with no edit; a future format change must be upgraded by the skill one file at a time, never a whole kb at once (owner, 2026-10-14)
- D16 (v3) once a kb is in use, every later message is a poke; the description also triggers on an existing `.context/kb/` · reason: 32 reminders in 399 owner messages (evidence.md)
- D17 (v3) a kb line and the code disagree → the code wins, fix the line · reason: STALE benchmark (best model 55 %), one stale-server miss in real use
- D18 (v3) a poke covers what the owner asked; extras → open.md; the report names extras · reason: new cost C11, 2 overscope complaints · rejected: scope-review subagent per poke (D10)
- D19 (v3) end.md always gives one model + effort line · reason: owner asked three times in one session, then wrote it as a kb rule himself · rejected: model-setup block (D10)
- D20 (v3) stale checks live in check.sh as info lines only (verified age > 30 days, state.md branch ≠ current, map.md without `reuse:`) · rejected: 28-day deletion, warnings that would fail old kbs
- D21 (v3) one section "with a repo workflow or harness": R-lines point to the repo's rules and skills, howto § ship lists its gates, state.md holds PR + ticket; ARC adds no gate, doc system or tracker · rejected: a BCP-specific reference file (the skill stays generic; the kb carries the repo specifics)
- D22 (v3) rules that were never followed in 23 sessions lose their wording, not their behavior: "reused X / new because" → LOCATE action + check.sh info; size words → not required; "every ~10 pokes" → "when a file feels long, before ship, at end"
- D23 (v3) start of session reads INDEX, state, rules, open · reason: every real session read open.md at start; the ≈150-line rule saved nothing (evidence.md)
- D24 (v3) hooks stay out (phase 4) until a measured gain exists; the one public hook kit has no users · rejected: SessionStart/SessionEnd hooks now

## open questions (recommendation first)
- Q3 precedents (`reuse:` lines): agent picks, owner vetoes (built this way) · or agent asks first
- Q6 (v3) should check.sh exit 0 on style findings (long lines, over budget) and 1 only on format breaks (ids, missing files, secrets, tracked files)? recommendation: keep exit 1 for all `!` lines; the real kbs show 2 and 13 old findings that an end-of-session pass can fix in touched lines
- Q7 (v3) trap sharing across features in one repo (the stale-server miss): recommendation: one harness-memory line per repo-wide trap, no `_repo/` layer (D14)
