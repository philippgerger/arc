# bug hunt (agent team)

## prompt
> Use the stick-and-poke skill: bug hunt on `<feature>`.

Team = whatever parallel-agent tool the harness has (workflow, subagents). None → run the areas one after another yourself.

## setup (lead agent)
1. Read kb INDEX, state, rules, traps, howto. Branch per state.md. Dev setup up, the probe works (howto.md). Blocked → stop, ask the owner.
2. Areas = kb howto.md § hunt areas (one per layer/flow of the feature). Missing → derive from map.md + recent commits, write them there.
3. Shared state: areas that write to the same app/database/account must not run at once. Give each area its own probe data (own account, record ids, temp dir) or run those areas in sequence.
4. Pass each agent the absolute kb path; agents do not write the kb, the lead does.
5. Use the repo's own testing/review skills or agents if present.

## phase 1 hunt (one agent per area, no code edits)
- probe the running app only on the probe setup (howto.md); scripts and proof in `.context/scratch/hunt/<area>/`
- per control/flow: every mode/viewport/platform the feature has; check the output, stored data, reload/restart, error paths; undo, redo, reset where they exist
- run the repo's existing test suites for the touched areas; a red test is a bug record
- one area = code review of `git diff <base>...HEAD`, defects only
- bug record: title · area · severity blocker|major|minor · steps · expected · actual · env · proof · cause file:line if clear

## phase 2 verify + report
- a second agent repeats each bug's steps; drop what does not repeat; dedupe
- kb open.md: verified bugs as B-lines, sorted by severity, with proof paths
- show the list; wait for the owner's pick

## phase 3 fix (after the pick)
- stick-and-poke loop per bug (one commit each, evidence before/after, kb delta)
- then the scope review and the repo gates (`references/ship.md` steps 3-4); push only on the owner's word
