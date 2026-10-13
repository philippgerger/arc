# end (close the session cleanly)

Prompt: `/arc end` or "we end this chat".

1. kb delta for anything not yet written (`references/loop.md` step 7); bump `verified:` on files you checked.
2. `sh <skill dir>/scripts/check.sh <feature>`; fix the `!` findings inside the kb (condense, correct dead paths). Existing ids stay as they are (never renumber); new lines use the right prefixes. `i` lines are info only.
3. state.md true: branch, `git log -1`, PR state, dev setup, test data, blockers. Uncommitted work: commit it if it is a finished step, else write one state.md line on what is half done and why.
4. Files: delete or move nothing. A probe from this session worth reusing → copy it to `.context/tools/` + one line in howto.md. Scratch looks big → mention it in the report; the owner decides.
5. Show the next-session prompt, ready to copy:
   - normal: `/arc <feature>` plus the first poke if known.
   - bug hunt next: `/arc hunt <feature>`; write the areas of this session's work into howto.md § hunt areas.
6. Only if the next task differs clearly from this one (e.g. mechanical cleanup after design work): one line with a model / effort suggestion, using the harness's current model names.
7. Report in the owner's style (rules.md): what is done, what is next, anything that waits on them.
