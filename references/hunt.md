# hunt (bug hunt, optionally with an agent team)

Prompt: `/arc hunt <feature>`. If the harness needs an explicit opt-in for multi-agent runs, the owner adds that phrase. No parallel tool → run the areas one after another yourself. Keep a team under 10 agents.

## setup (lead agent)
1. Read kb INDEX, state, rules, traps, howto. Branch per state.md. Dev setup up, the probe works. Blocked → stop, ask the owner.
2. Areas = howto.md § hunt areas (one per layer or flow). Missing → derive from map.md + recent commits, write them there.
3. Areas that write to the same app, database or account must not run at once: own test data each, or in sequence.
4. Each agent gets the absolute kb path and its area; agents do not write the kb, the lead does. Use the repo's own testing or review skills if present.

## phase 1 hunt (one agent per area, no code edits)
- probe the running app per howto.md; scripts and proof in `.context/scratch/hunt/<area>/`
- per flow: every mode, viewport or platform the feature has; output, stored data, reload or restart, error paths; undo, redo, reset where they exist
- run the repo's existing tests for the touched areas; a red test is a bug record (unless state.md lists it as red before the feature)
- one area = code review of `git diff <base>...HEAD`, defects only
- bug record: title · area · severity blocker|major|minor · steps · expected · actual · proof · cause file:line if clear

## phase 2 verify + report
- a second agent repeats each bug's steps; drop what does not repeat; dedupe
- open.md: verified bugs as B-lines, sorted by severity, with proof paths
- show the list; wait for the owner's pick

## phase 3 fix (after the pick)
- the loop per bug (`references/loop.md`: one commit each, evidence before and after, kb delta)
- then the gates and the scope review of `references/ship.md`; push only on the owner's word
