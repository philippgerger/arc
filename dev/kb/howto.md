verified: 2026-10-14 · commands only · run from repo root

## test scripts (scratch repos; run with `sh` and `dash`; all must behave as noted)
- setup: `S=$(mktemp -d); git -C $S init -q -b main repo; git -C $S/repo commit -q --allow-empty -m init; mkdir $S/repo/sub`
- from subdir + tricky purpose: `cd $S/repo/sub && sh <skill>/scripts/init.sh feat-a 'drag & drop #x / a\b'` → kb at repo root, purpose verbatim in INDEX.md, `/.context/` in .git/info/exclude, `git status` clean
- rerun: same command → `exists … (not overwritten)`, exit 1
- bad name: `init.sh ../x` → refused, exit 1
- detached HEAD: `git checkout --detach; init.sh feat-b` → branch `(detached)`, exclude line not duplicated
- worktree: `git worktree add ../wt -b wtb; cd ../wt; init.sh feat-c` → works, status clean
- already ignored: repo with `.context` in .gitignore → no exclude line added
- outside a repo → `not inside a git repo`, exit 1
- copy: `init.sh feat-x --from <repo>/.context/kb/feat-a` → copied; `--from /tmp` → `not a kb`, exit 1
- check fresh kb: `check.sh feat-a` → `ok`, exit 0
- check seeded faults (dup `D1`, prefix `X2`, missing map path, `api_key: <long value>`, png in `.context/`, tool reading `scratch/`) → each reported, exit 1
- check real kb read-only: any repo with `.context/kb/` → findings only, `git status` unchanged
- check stale infos: `verified: 2026-01-01` in a file → `i … over 30 days ago`; state.md `- branch: \`other\`` → `i state.md: branch …`; map.md without `reuse:` → `i map.md: no reuse: line`; all three never change the exit code

## check the skill text
- no personal/stack leftovers: `grep -rniE "philipp|vault|conductor|zsh|tsc|opus|sonnet|haiku|scope-drift|use a workflow|stick-and-poke\.md|bughunt|end-of-chat" references templates scripts` → no output (SKILL.md may name "stick and poke" as legacy trigger only)

## evals (run for v3, repeat after a rule change)
- script: `/arc init` → `/arc plan` → 3 pokes → `/arc hunt` → `/arc end`, headless `claude -p` turns in a throwaway worktree, old skill vs new skill, same prompts; then init + 1 poke in a bare repo
- measure: tool calls and context tokens before the first code edit (mine the transcript in `~/.claude/projects/`), errors, kb tree, `check.sh` on the result; record in evidence.md § evals
