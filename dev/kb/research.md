verified: 2026-10-09 · similar tools (researched 2026-10-09) · take = goes into v2 · skip = deliberately not copied
finding: none combines a small-request loop on an existing product with a budgeted memory. Our edge: budgets, current-truth-only, D-lines, poke loop.

## Anthropic: long-running agent harness (closest match)
- what: initializer session writes `init.sh`, `claude-progress.txt`, feature list (JSON), first commit; each later session does one feature
- facts: feature list ~200 entries {category, description, steps, passes}; all start failing; agent may only flip `passes`; "unacceptable to remove or edit tests"; JSON chosen because models overwrite it less than Markdown
- facts: session start = pwd, git log + progress, pick top failing feature, run init.sh, smoke test before new work
- facts: end each session clean and mergeable; compaction alone not enough; e2e via browser automation beat unit tests/curl
- take: checks.json flag-only · smoke test at start · clean-state end rule · probe scripts
- skip: progress log (history; git log covers it)
- src: https://www.anthropic.com/engineering/effective-harnesses-for-long-running-agents

## Anthropic: context engineering
- facts: structured note-taking outside the context window; just-in-time loading via paths/identifiers; subagents return condensed summaries
- take: confirms kb = pointers, read on demand
- src: https://www.anthropic.com/engineering/effective-context-engineering-for-ai-agents

## Superpowers (obra, MIT)
- what: Claude Code plugin, ~15 skills: brainstorming → worktrees (clean test baseline) → writing-plans → subagent-driven-development / executing-plans → TDD → requesting-code-review → finishing-a-development-branch
- also: systematic-debugging (root cause first), verification-before-completion, receiving-code-review, dispatching-parallel-agents, writing-skills
- facts: no memory across sessions
- take: clean baseline · root cause before fix · fresh evidence before "done" · verify review feedback before agreeing
- skip: test-first everywhere, 2–5 min task plans
- src: https://github.com/obra/superpowers

## Agent OS (Builder Methods)
- what: 3 layers: standards (how), product (mission, roadmap, tech-stack), specs (what next)
- facts: `/shape-spec` asks questions + identifies similar features in the codebase to reference; v3 defers spec writing to the harness plan mode; `/discover-standards` derives standards from code; index.yml picks relevant standards
- take: precedents (confirms) · standards from code · plan via harness plan mode
- skip: product mission/roadmap files, standards index
- src: https://buildermethods.com/agent-os/concepts · https://github.com/buildermethods/agent-os/discussions/310

## Kiro (AWS)
- what: steering files product.md / tech.md / structure.md always loaded + per-feature specs requirements.md / design.md / tasks.md
- facts: acceptance criteria in EARS: "WHEN x THE SYSTEM SHALL y"; quick spec skips approval gates; tasks run in dependency waves
- take: repo-level layer (`_repo/`) · EARS format for checks · small/large modes
- skip: 3 spec docs per feature
- src: https://kiro.dev/docs/cli/steering/ · https://kiro.dev/docs/specs/index

## GitHub Spec Kit
- what: constitution → specify → clarify → plan → tasks → implement
- facts: brownfield works mostly via the workflow; community `brownfield-bootstrap` extension derives constitution from code; Thoughtworks: teams still experimenting
- take: constitution ≈ our R-lines (confirms)
- skip: spec-first pipeline
- src: https://www.braingrid.ai/blog/github-spec-kit-tutorial-existing-project · https://www.thoughtworks.com/en-au/radar/languages-and-frameworks/github-spec-kit

## BMAD method
- what: persona agents (architect, PM…); brownfield `document-project` scan
- facts: community Claude skill version is read-only, modes Create / Update / Validate
- take: update/validate modes for kb-check.sh
- skip: personas, codebase flattening
- src: https://cdn.jsdelivr.net/npm/@ptnglobal/bmad-method@4.43.1/docs/working-in-the-brownfield.md

## Cline Memory Bank
- what: memory-bank/ with projectbrief, productContext, activeContext, systemPatterns, techContext, progress
- facts: docs recommend short files, activeContext = current state only
- take: nothing new (same idea; we enforce budgets, they recommend)
- src: https://docs.cline.bot/features/memory-bank.md
