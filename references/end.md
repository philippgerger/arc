# end (close the session cleanly)

Prompt: `/arc end` or "end of chat".

1. kb delta for anything not yet written (`references/loop.md`, KB DELTA); bump `verified:` on files you checked.
2. `sh <skill dir>/scripts/check.sh <feature>`. Fix findings only in lines you wrote or touched this session, plus dead paths in map.md (correct the path; delete the line only if the file is gone for good). Older findings: list them in the report, no mass rewrite unless the owner asks. Existing ids stay. `i` lines are info only.
3. state.md true: branch, `git log -1`, PR and ticket state, dev setup, test data, blockers. Uncommitted work: commit it if it is a finished step, else one state.md line on what is half done and why.
4. Files: delete or move nothing. A probe from this session worth reusing → copy it to `.context/tools/` + one line in howto.md. Scratch looks big → say so in the report; the owner decides.
5. Show the next-session prompt, ready to copy: `/arc <feature>` plus the first poke if known; `/arc hunt <feature>` when a bug hunt is next (then write this session's areas into howto.md § hunt areas).
6. One line: the model and effort you suggest for the next session, with the harness's current names, and why (mechanical cleanup needs less than design work).
7. Report in the owner's style (rules.md): what is done, what is next, anything that waits on them.
