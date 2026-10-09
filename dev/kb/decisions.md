verified: 2026-10-09 · G goal · P owner preference · D decision (· rejected: …) · Q open question (recommendation first). Never renumber.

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
- D7 do not copy from research: 3 spec docs per feature (Kiro/Spec Kit), personas (BMAD), test-first everywhere, 2–5 min task plans (Superpowers), progress log (Anthropic) · reason: heavy or history
- D8 v2 does not merge before phase 3 evals pass

## open questions (recommendation first)
- Q1 checks file: JSON (Anthropic: models overwrite JSON less) · or Markdown (matches kb)
- Q2 traps: all in `_repo/` · or also a feature section
- Q3 precedents: agent picks, owner vetoes · or agent asks first
- Q4 Superpowers wording: ideas only, own words · or copy with MIT credit
- Q5 command palette: add to ROADMAP (single `/stick-and-poke <mode>` in phase 1, `status` in phase 2, short commands phase 4) · or not
- Q6 open a PR for `improve/universal-repo-fit` now · or after phase 1
