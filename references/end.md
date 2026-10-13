# end (close the session cleanly)

Prompt: `/arc end` or "we end this chat".

1. kb delta for anything not yet written (`references/loop.md` step 7); bump `verified:` on files you checked.
2. `sh <skill dir>/scripts/check.sh <feature>`; fix what it reports (condense, drop dead paths, fix ids).
3. state.md true: branch, `git log -1`, PR state, dev setup, test data, blockers. Uncommitted work: commit it if it is a finished step, else write one state.md line on what is half done and why.
4. `.context/scratch/`: delete what no open kb line points to. A reusable probe → `.context/tools/` + one line in howto.md. Proof of an open B-line stays.
5. Show the next-session prompt, ready to copy:
   - normal: `/arc <feature>` plus the first poke if known.
   - bug hunt next: `/arc hunt <feature>`; write the areas of this session's work into howto.md § hunt areas.
6. Only if the next task differs clearly from this one (e.g. mechanical cleanup after design work): one line with a model / effort suggestion, using the harness's current model names.
7. Report in the owner's style (rules.md): what is done, what is next, anything that waits on them.
