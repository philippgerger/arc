verified: 2026-10-14 · replace lines, never append versions

## repo / branch
- repo: github.com/philippgerger/arc (private; co-workers need access) · base `main` (85d903a = v2 as installed)
- branch `philippgerger/arc-v3`: v3 review and rebuild (worktree `~/.claude/skill-worktrees/arc-v3`, never the installed copy)

## done
- v1 review fixes (rules.md R1-R18), research round 1 (research.md)
- v2: name `arc`, `/arc <cmd>` commands, size-scaled loop, ids + line-length rules, scratch/tools hygiene, `init.sh --from`, `scripts/check.sh`, README
- v3: evidence from 23 sessions (evidence.md), research round 2 (research.md), review table (review.md), decisions D15-D24, SKILL.md and references rewritten, check.sh stale infos, CHANGELOG, evals (evidence.md § evals)

## next
- owner review of the v3 PR; the owner merges, then `git -C ~/.claude/skills/arc pull`
- trigger tests (ROADMAP status) · repeat the evals after the next rule change

## blockers
- none
