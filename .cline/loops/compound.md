# Compound Memory

Cross-session learnings from the 4-step loop. Append one entry per closed loop.

Format:
```
### <date> — <one-line summary>
- **Goal:** ...
- **Approach:** ...
- **What worked:** ...
- **What to avoid:** ...
- **Reusable pattern:** ...
```

### 2026-12-03 — Add chezmoi bootstrap script
- **Goal:** Add `scripts/bootstrap.sh` that installs chezmoi and applies dotfiles, idempotently.
- **Approach:** POSIX shell script with official chezmoi install URL, `chezmoi init --apply`.
- **What worked:** chezmoi installed successfully (v2.74.2), script runs without error, executable bit set.
- **What to avoid:** shellcheck not available in test env — add shellcheck to CI for future loops.
- **Reusable pattern:** `set -euo pipefail` + `command -v` check for idempotent tool installation.

## How compounding works

Each closed loop appends here. The next session starts by reading the last 3–5 entries so context compounds instead of resetting. This replaces global context injection with a lightweight, explicit log you control. Hidden in `.cline/` — no repo clutter.

## How Compounding Feeds Into Memory

At the end of each loop's Review phase, `compound.md` entries are fed into the memory bank:

| compound.md field | Memory bank target |
|-------------------|-------------------|
| Goal | `.cline/memory/project.md` — Active/Completed Tasks |
| Approach | `.cline/memory/architecture.md` — Code Structure / Architecture Decisions |
| What worked / What to avoid | `.cline/memory/decisions.md` — ADR entries (rationale, consequences) |
| Reusable pattern | `.cline/memory/session.md` — Insights / Patterns to Reuse |
| Full summary | `.cline/memory/session.md` — Next Steps / Open Questions |

The memory bank is the agent's long-term project memory: what this project is about, its architecture, and decisions made. `compound.md` is the per-loop feed that keeps it current.