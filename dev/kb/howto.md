verified: 2026-10-13 · commands only · run from repo root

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

## check the skill text
- no personal/stack leftovers: `grep -rniE "philipp|vault|conductor|zsh|tsc|opus|sonnet|haiku|scope-drift|use a workflow|stick-and-poke\.md|bughunt|end-of-chat" references templates scripts` → no output (SKILL.md may name "stick and poke" as legacy trigger only)

## evals (phase 3, not built yet)
- plan: init + 3 pokes on a Python CLI, a web app, a Go service; score howto commands run, map paths exist, fresh session resumes from kb alone; use skill-creator eval harness
