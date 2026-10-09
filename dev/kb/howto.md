verified: 2026-10-09 · commands only · run from repo root

## test init.sh (scratch repos; all must behave as noted)
- setup: `S=$(mktemp -d); git -C $S init -q -b main repo; git -C $S/repo commit -q --allow-empty -m init; mkdir $S/repo/sub`
- from subdir + tricky purpose: `cd $S/repo/sub && sh <skill>/scripts/init.sh feat-a 'drag & drop #x / a\b'` → kb at repo root, purpose verbatim in INDEX.md, `/.context/` in .git/info/exclude, `git status` clean
- rerun: same command → `exists … (not overwritten)`, exit 1
- bad name: `init.sh ../x` → refused, exit 1
- detached HEAD: `git checkout --detach; init.sh feat-b` → branch `(detached)`, exclude line not duplicated
- worktree: `git worktree add ../wt -b wtb; cd ../wt; init.sh feat-c` → works, status clean
- already ignored: repo with `.context` in .gitignore → no exclude line added
- outside a repo → `not inside a git repo`, exit 1

## check the skill text
- no personal/stack leftovers: `grep -rniE "philipp|vault|conductor|zsh|tsc|opus|sonnet|haiku|scope-drift|use a workflow" SKILL.md references templates scripts` → no output

## evals (phase 3, not built yet)
- plan: init + 3 pokes on a Python CLI, a web app, a Go service; score howto commands run, map paths exist, fresh session resumes from kb alone; use skill-creator eval harness
