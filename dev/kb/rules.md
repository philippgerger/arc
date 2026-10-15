verified: 2026-10-14 · invariants of the skill (each was a real defect in the original; never reintroduce)

## portability
- R1 scripts are POSIX `sh` (original was zsh-only; zsh missing on stock Linux/CI)
- R2 no hardcoded install path; refer to "this skill's dir" (personal, project and plugin installs differ)
- R3 init.sh works from any subdir (cd to `git rev-parse --show-toplevel`)
- R4 user text into sed is escaped (`\ # &`); feature name: no `/`, no leading `.`
- R5 handles detached HEAD, missing origin/HEAD (fallback main/master), repo without commits
- R6 `.context/` kept out of git via `.git/info/exclude` (local), never by editing committed `.gitignore`

## universality
- R7 no owner names, personal vaults, Conductor, personal skills, pinned model versions; say "the owner", model tiers
- R8 no stack assumptions: evidence = UI, CLI run, request or test; checks come from howto.md, not `tsc`
- R9 map layers come from the repo, not a fixed template
- R10 commands for howto come from CI config + build files, run once, else `(unverified)`
- R11 optional tools fall back: no workflow/team tool → subagents → sequential
- R12 generic trigger words (ship, push, bug hunt, end of chat) only act when skill named or a kb exists

## process
- R13 kb is per checkout: worktree/subagents get the absolute kb path; one writer
- R14 parallel hunt areas that share app/db state get own probe data or run in sequence
- R15 ship: merge vs rebase per repo convention; never force-push a shared branch
- R16 ask before moving other files in `.context/` (other tools may own them)
- R17 no secrets in kb
- R18 one fact one place: no duplicated skeletons/rules across files; no step numbers that can drift
- R19 scripts/check.sh is read-only and advisory; new kb hygiene rules go there as checks, not as more skill text
- R20 the skill never deletes or moves files outside `.context/kb/` on its own (owner 2026-10-13: scratch is used by tools and kb lines; nothing may break or get lost); check.sh reports scratch as info only
- R21 existing kbs are never mass-rewritten: findings get fixed in touched lines only; condensing never drops R/D lines or still-true traps (owner 2026-10-13)
- R22 the kb format is frozen for existing kbs: a change must be read by the skill without a migration, or upgraded one file at a time (owner 2026-10-14)
- R23 a new check in check.sh that an existing kb cannot satisfy is an `i` line, never a `!` finding
- R24 a rule stays only with a cost (ROADMAP) and evidence that it is followed or needed; a wording rule nobody follows gets cut (evidence.md)
- R25 the skill text names no WILD repo, vault, harness or tracker; repo specifics live in the kb R-lines of that repo
