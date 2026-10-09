# bug hunt (agent team)

## prompt
> Use a workflow. Use the stick-and-poke skill: bug hunt on `<feature>`.

## setup (lead agent)
1. Read kb INDEX, state, rules, traps, howto. Branch per state.md. Dev setup up, probe login works (howto.md). Blocked → stop, ask the owner.
2. Areas = kb howto.md § hunt areas (one per layer/flow of the feature). Missing → derive from map.md + recent work, write them there.
3. Useful skills if present: `engineering:testing-strategy`, `scratch-testing`, `code-review`, `engineering:debug`, the repo's area skills.

## phase 1 hunt (one agent per area, parallel, no code edits)
- probe the running app only on the probe setup (howto.md); scripts and shots in `.context/scratch/hunt/<area>/`
- per control: every viewport/mode the feature has; check UI, stored data, reload, published/output view; undo, redo, reset
- one area = code review of `git diff <base>...HEAD`, defects only
- bug record: title · area · severity blocker|major|minor · steps · expected · actual · env · shot · cause file:line if clear

## phase 2 verify + report
- a second agent repeats each bug's steps; drop what does not repeat; dedupe
- kb open.md: verified bugs as B-lines, sorted by severity, with shot paths
- show the list; wait for the owner's pick

## phase 3 fix (after the pick)
- stick-and-poke loop per bug (one commit each, evidence before/after, kb delta)
- then the scope review and the repo gates; push only on the owner's word
