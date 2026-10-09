# ship (only on the owner's word, e.g. "push", "check", "make it merge ready")

1. rebase on the base branch; conflicts → resolve, re-probe touched areas
2. reinstall / rebuild what the repo needs; restart the dev setup (kb howto.md)
3. run every gate of the repo (kb howto.md § ship; CLAUDE.md/AGENTS.md wins)
4. scope review: a scope-drift / review subagent with the task list (kb rules + open) and success checks; a pause verdict → ask the owner
5. push; open or update the PR with the repo's PR template/skill; check the merge state
6. kb: state.md (head, PR, gates) · report · never merge unless the owner says "merge"

## after merge (distill)
- sync the base branch; new branch for the next block
- durable system knowledge (how it works) → the repo's committed docs (vault, docs/), not the kb
- kb: reset state.md; open.md keeps only real open items; map.md stays; rules.md keeps R + still-valid D
