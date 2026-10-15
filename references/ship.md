# ship (only on the owner's word: "ship", "push", "make it merge ready")

1. Bring in the base branch the repo's way: rebase only if the branch is unpublished or the repo asks for it, else merge; never force-push a shared branch. Conflicts → resolve, re-probe the touched areas.
2. Reinstall or rebuild what the repo needs; restart the dev setup (howto.md).
3. Run every gate of howto.md § ship (= what CI runs; the repo's own gates and review agents, in the repo's order).
4. Scope review: a fresh-context subagent (the repo's review agent if one exists) gets the diff vs base, rules.md, open.md and the success checks; it reports drift, unasked changes, missed checks, broken R-lines. A stop verdict → ask the owner.
5. Push; open or update the PR with the repo's template. Build the body from the kb: what and why (D-lines), how it was checked, known gaps (open B-lines). The PR holds the text; the kb keeps no copy. Check CI and merge state.
6. state.md (head, PR, gates) · report · never merge unless the owner says "merge".

## after merge (distill)
- sync the base branch; new branch for the next block
- lasting knowledge of how the system works → the repo's committed docs, not the kb
- kb: reset state.md; open.md keeps only real open items; map.md stays; rules.md keeps R + still-valid D
- feature done for good → the owner may ask to move the kb to `.context/_archive/<date>/<feature>/`; never on your own
