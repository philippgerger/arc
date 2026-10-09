# kb format (AI-only memory of one feature)

Path: `.context/kb/<feature>/` (created by `scripts/init.sh`). Written for agents, not humans. Truth = code; kb = pointers, rules, state.

## files (budget in lines; over budget → condense before adding)
- INDEX.md (20): what, where, file table, active workflow
- state.md (40): branch, PR, dev setup, data, blockers
- rules.md (60): R = standing rules, D = decisions (numbered, never renumber)
- map.md (120): `file → job → identifiers`, grouped by layer
- traps.md (40): `symptom → cause → fix`
- howto.md (60): commands only
- open.md (40): B bugs, F ideas, Q questions, P parked; delete when done

## line rules
- one fact per line, one place per fact; change = replace the line
- fragments, `key: value`, arrows; real identifiers and paths; no prose, no history, no "we"
- first line of each file: `verified: <date> · budget: <n> lines`
- link committed docs and notes by path/name; never copy them or code
- a fact you did not check against code/system → mark `(unverified)`
- no secrets: test accounts by name, never passwords, tokens or keys
