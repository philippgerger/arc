verified: 2026-10-13 · replace lines, never append versions

## repo / branch
- repo: github.com/philippgerger/arc (renamed from stick-and-poke; private; co-workers need access) · base `main` (6df1448 = original skill)
- branch `improve/universal-repo-fit`: v1 portability fixes + ROADMAP + dev kb (merged into the v2 branch)
- branch `philippgerger/rl3c3`: v2 = rename to ARC + light-by-default + check.sh + README (D9-D14)

## done
- v1 review fixes (rules.md R1-R18), research of 7 tools (research.md)
- v2: name `arc`, `/arc <cmd>` commands, size-scaled loop, ids + line-length rules, scratch/tools hygiene, `init.sh --from`, `scripts/check.sh`, README for co-workers
- check.sh validated read-only on a real kb (bcp-app spokane, 2 features, ~450 lines): found stale migration paths, reused prefixes, 1.4 GB scratch, tools reading scratch

## next
- owner review of v2; PR when asked
- owner install switched 2026-10-13: `~/.claude/skills/arc` (clone of main); old skill + kb snapshot of all workspaces in `~/.claude/skill-backups/` (rollback: move `stick-and-poke-2026-10-13` back, remove `skills/arc`)
- update the install: `git -C ~/.claude/skills/arc pull`
- phase 3 evals (ROADMAP) before sharing widely

## blockers
- none
