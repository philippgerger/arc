verified: 2026-10-14 · scope: developing the arc skill (formerly stick-and-poke) itself (not used by the skill at runtime)
read: this file, then state.md, then decisions.md. Others when the task needs them.

| file | holds | read when |
|---|---|---|
| state.md | branch, commits, what is done, next step | every session start |
| decisions.md | owner's goals + preferences (G/P), decisions (D, with rejected options), open questions (Q) | before any change or proposal |
| rules.md | invariants of the skill: what must stay true (fixed in v1 review, never reintroduce) | before editing skill files |
| research.md | similar tools and sources, two rounds, adopted / rejected with reasons | before proposing new ideas |
| evidence.md | what 23 real sessions showed: start-up cost, rules followed or ignored, owner friction | before changing a rule |
| review.md | v3 table: every rule, file, command, script with keep / change / cut and its cost | before changing a rule |
| ideas.md | ideas + rationale not in ROADMAP.md: precedents, kb enrichment, command palette | when working on v2 |
| traps.md | environment/tool traps hit while working on this repo | before running git or scripts |
| howto.md | how to test init.sh, check.sh and the skill text | before verifying a change |

plan (costs, status, cuts): `../../ROADMAP.md` (one place; not copied here) · versions: `../../CHANGELOG.md`
skill entry: `../../SKILL.md` · references: `../../references/` · scripts: `../../scripts/init.sh`, `check.sh` · human docs: `../../README.md`
