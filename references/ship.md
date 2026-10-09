# ship (only on the owner's word, e.g. "push", "make it merge ready")

1. bring in the base branch the repo's way: rebase only if the branch is unpublished or the repo asks for it, else merge (never force-push a shared branch); conflicts → resolve, re-probe touched areas
2. reinstall / rebuild what the repo needs; restart the dev setup (kb howto.md)
3. run every gate of howto.md § ship (= what CI runs; repo instructions win)
4. scope review: a fresh-context subagent (a repo review/scope agent if one exists) gets the diff vs base, rules.md, open.md and the success checks; it reports drift, unasked changes, missed checks. A pause verdict → ask the owner
5. push; open or update the PR with the repo's PR template; check CI and merge state
6. kb: state.md (head, PR, gates) · report · never merge unless the owner says "merge"

## after merge (distill)
- sync the base branch; new branch for the next block
- durable system knowledge (how it works, not how it went) → the repo's committed docs, not the kb
- kb: reset state.md; open.md keeps only real open items; map.md stays; rules.md keeps R + still-valid D
- feature done for good → ask, then move the kb to `.context/_archive/<date>/<feature>/`
