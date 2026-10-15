# kb format (AI-only memory of one feature)

Path: `.context/kb/<feature>/` (created by `scripts/init.sh`). Written for agents, not humans. Truth = code; kb = pointers, decisions, traps, state.

## files (budget in lines)

Over budget → condense the lines you add or touch; report older overflow to the owner, no mass rewrite. Condense = shorter wording, merged duplicates, done items out. Never drop an R-line, a D-line (or its `rejected:`), or a trap that is still true; if they do not fit, tell the owner instead.
- INDEX.md (20): purpose, code roots, committed docs, extra files
- state.md (40): branch, PR, ticket, dev setup, test data, known red, blockers
- rules.md (60): R standing rules, D decisions
- map.md (120): `file → job → identifiers` by layer, `reuse:` lines, flows
- traps.md (40): `symptom → cause → fix`
- howto.md (60): commands only
- open.md (40): B bugs, F features and milestones, Q questions for the owner, P parked

An extra file is allowed for one topic too big for lines (research, options): budget in its header (default 40), listed in INDEX with "read when", deleted once decided (the decision → a D-line).

## line rules
- one fact per line, one place per fact; change = replace the line
- fragments, `key: value`, arrows; real identifiers and paths; no prose, no history, no "we"
- a line stays under ~200 characters; longer → split it, or the detail belongs in code comments or committed docs
- first line of each file: `verified: <date> · budget: <n> lines`; bump the date when you check the file against reality
- a fact you did not check against code or the system → `(unverified)`
- no secrets: test accounts by name, never passwords, tokens, keys or cookies

## ids
- rules.md: `R<n>` and `D<n>` only. open.md: `B<n>`, `F<n>`, `Q<n>`, `P<n>` only. No other prefixes.
- numbers never get reused or renumbered; one sequence per prefix per feature
- a D-line the owner changes later: replace its text, keep its number, add the date
- ids from outside (review findings, tickets) go in the text: `B17 (review #7) …`
- D-lines may end with `(owner, <date>)`; that is the only date allowed outside `verified:`

## per file
- state.md: only what the next session needs. Proof of done work, old test decks, past heads → delete.
- rules.md R-lines: the owner's standing rules, and one line per repo rule or skill that matters here, as a pointer ("load skill X before Y"), never a copy.
- map.md: a `reuse:` line names existing parts to copy patterns from; a flow line is `flow <name>: action → file → file → result`; data: type file + table, never copies.
- howto.md: one line per command or tool. Usage details live in the tool's header comment, not here.
- open.md: the next items first, in order.

## files around the kb
- `.context/tools/`: reusable scripts, each with a one-line usage header. New data a new tool needs (fixtures, selections) → `.context/tools/data/`.
- `.context/scratch/`: new throw-away files (proof, logs, probes, dumps).
- `.context/_archive/<date>/`: retired material. Never read.
- Existing files anywhere in `.context/` outside `kb/` (incl. scratch): never delete or move them without the owner's ok; tools and kb lines may point to them.
