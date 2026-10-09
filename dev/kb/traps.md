verified: 2026-10-09 · one trap per line: symptom → cause → fix

- `zsh: not found` running old init.sh → cloud container/stock Linux has no zsh → scripts are POSIX sh (rules.md R1)
- stop hook says "no remote branch" after a successful push → shallow clone only tracks `main`, no remote-tracking ref → `git fetch origin +refs/heads/<b>:refs/remotes/origin/<b>` then `git branch -u origin/<b>`
- new branch push rejected 413 from shallow clone → stale shallow base → `git fetch origin main` before pushing (unverified: from session tool notes, not hit)
- `.context/` content lost between sessions → gitignored + container is ephemeral → durable notes go in committed files (dev/kb)
- sed replacement mangles text with `&` or `#` → unescaped replacement → escape `\ # &` (init.sh `esc`)
- wireframe/hunt agents can't find the kb → git worktrees don't contain gitignored `.context/` → pass the absolute kb path
