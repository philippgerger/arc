# end of chat (step 6; Philipp pastes the prompt below)

> We end this chat. Use the stick-and-poke skill: end of chat.

1. kb delta for everything not yet written (stick-and-poke step 7 rules); bump `verified:`; condense files over budget.
2. state.md true: branch, `git log -1`, PR state, stacks, probe data, blockers.
3. `.context/scratch/`: delete throw-away probes; a reusable one → `.context/tools/` + a line in howto.md.
4. Write the next-chat prompt and show it:
   - normal: "Use the stick-and-poke skill on `<feature>`." plus the first poke if known.
   - test/bug hunt next: "Use the stick-and-poke skill: bug hunt on `<feature>`." (areas = the work of this chat; write them into kb howto.md § hunt areas).
   - end it with: "At chat end, use the stick-and-poke skill: end of chat."
5. Under the prompt, add the model setup for the next chat as copy-paste blocks (see below).
6. Report in the owner's style (kb rules.md).

## model setup (step 5)

Pick from the next task, not from habit. Give one line of reason for each pick.

- Lead model + thinking: Opus for planning, cross-file fixes, design calls; Sonnet for clear, repeated, mechanical work; Haiku only for lookups. Thinking: `low` (mechanical), `medium` (normal pokes), `high` (new feature, hard bug), `xhigh`/`max` (only for architecture or a stuck problem).
- Agent team: say yes only when the task splits into parallel parts that each need their own context (hunt areas, many pages, many Figma frames). Else say no: one lead is cheaper. Per role: model + thinking + count. Keep under 10 agents.

Show three blocks (each its own fence, ready to copy):

```text
Model: <Opus 5.5 | Sonnet 5 | Haiku 4.5> · Thinking: <low | medium | high | xhigh | max>
```

```text
Agent team: no
```
or
```text
Agent team: yes. Use a workflow. Roles: <role> on <model>, thinking <level>, <n> agents; <role> on <model>, thinking <level>, <n> agents. Lead stays on <model>, thinking <level>.
```

The model block sets the session (Conductor model picker or `/model`); the team block goes at the end of the next-chat prompt.
