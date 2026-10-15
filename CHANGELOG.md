# Changelog

## 3.0 (2026-10-14)

Review of v2 against 23 real sessions and 15 outside sources (`dev/kb/evidence.md`, `dev/kb/research.md`, `dev/kb/review.md`). The kb format did not change: every existing kb works as it is, with no migration.

Changed
- The skill applies to every later message once a kb is in use; the user does not have to say "arc" again. The description also triggers when `.context/kb/` exists in the repo, and on `$arc` (Codex).
- A kb line and the code disagree → the code wins; fix the line. Stated once in SKILL.md.
- A poke covers what the owner asked; extras go to open.md, not into code. The report names anything built beyond the ask.
- Start of session reads INDEX, state, rules and open, then reports the state in ≤ 5 lines.
- End of session always gives one model and effort line for the next session.
- The reuse rule is an action in LOCATE ("name the existing part you copy"); `check.sh` reports a map.md without a `reuse:` line.
- New section "with a repo workflow or harness": the kb points to the repo's gates, review agents, docs and tickets, and copies none of them.
- `templates/kb/state.md` has a `ticket:` field next to `PR:`.
- `init` builds no code, even when the purpose names a script.
- `scripts/check.sh` adds three info lines (never findings): `verified:` older than 30 days, state.md branch different from the checked-out branch, map.md without `reuse:`.

Cut
- loop.md "why this shape" and "anti-patterns" (duplicates), the "every ~10 pokes" check rule, the "report reused X / new because" wording rule, the conditional on the model line at end.

Size (`wc -w`): SKILL.md 850 → 869 words (four new rules, one new section); references 2,223 → 2,191 words (loop.md 634 → 539, kb-format.md 486 → 546, hunt.md 346 → 335, end.md 247 → 239, plan.md 265 → 279, ship.md 245 → 253); total 3,073 → 3,060.

## 2.0 (2026-10-13)

Rename to ARC, `/arc <cmd>` commands, light by default (size-scaled loop, harness first), D-lines with `rejected:`, `reuse:` lines, `init.sh --from`, `scripts/check.sh`, README. Never delete or move files outside the kb; never mass-rewrite an existing kb.

## 1.0 (2026-10-09)

First version as "stick-and-poke": kb per feature in `.context/kb/<feature>/`, the poke loop, plan, bug hunt, ship, end of chat.
