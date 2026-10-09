# end of chat (the owner pastes the prompt below)

> We end this chat. Use the stick-and-poke skill: end of chat.

1. kb delta for everything not yet written (stick-and-poke step 7 rules); bump `verified:`; condense files over budget.
2. state.md true: branch, `git log -1`, uncommitted work, PR state, dev setup, probe data, blockers.
3. `.context/scratch/`: delete throw-away probes; a reusable one → `.context/tools/` + a line in howto.md.
4. Write the next-chat prompt and show it:
   - normal: "Use the stick-and-poke skill on `<feature>`." plus the first poke if known.
   - bug hunt next: "Use the stick-and-poke skill: bug hunt on `<feature>`." (areas = the work of this chat; write them into kb howto.md § hunt areas).
   - end it with: "At chat end, use the stick-and-poke skill: end of chat."
5. Under the prompt, add the model setup for the next chat (below).
6. Report in the owner's style (kb rules.md).

## model setup (step 5)

Pick from the next task, not from habit, among the models the harness offers now (use their current names). One line of reason per pick.

- Lead: the largest model for planning, cross-file fixes, design calls; a mid model for clear, repeated, mechanical work; the smallest only for lookups. Reasoning/thinking effort, if the harness has it: low (mechanical), medium (normal pokes), high (new feature, hard bug), highest only for architecture or a stuck problem.
- Agent team: yes only when the task splits into parallel parts that each need their own context (hunt areas, many pages, many frames). Else no: one lead is cheaper. Per role: model + effort + count. Keep under 10 agents.

Show two blocks, each its own fence, ready to copy:

```text
Model: <model> · Effort: <level>
```

```text
Agent team: no
```
or
```text
Agent team: yes. Roles: <role> on <model>, effort <level>, <n> agents; <role> on <model>, effort <level>, <n> agents. Lead stays on <model>, effort <level>.
```

The model block sets the session (the harness's model picker or `/model`); the team block goes at the end of the next-chat prompt.
