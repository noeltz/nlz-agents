# Skills — Cline Universal Agent Framework

Phase skills for the 4-phase loop: **brainstorm → plan → work → review → compound**

Each skill is a phase with defined exit conditions. Cline auto-detects the current phase by inspecting `.cline/loops/current/` state files and routes itself — skills are read for guidance, not invoked by name.

## Skills

| Skill | File | Phase | Purpose |
|-------|------|-------|---------|
| Brainstorm | `brainstorm.md` | 1 (diverge) | Explore goals, options, trade-offs, risks. Write `plan.md`. |
| Plan | `plan.md` | 2 (converge) | Pick approach, define scope, deliverables, exit conditions. Write `plan-ready.md`. |
| Work | `work.md` | 3 (execute) | Execute deliverables via auto-triggered agents. Verify exit conditions. Write `work-log.md`. |
| Review | `review.md` | 4 (audit) | Audit work against plan. Write `review.md`. Update memory bank. Close loop. |

## Auto-triggered agents (via `spawn_agent`)

During Work and Review phases, cline auto-triggers agents from `.cline/agents/`:

| Deliverable type | Agent | File |
|------------------|-------|------|
| chezmoi template / dotfile / install script | chezmoi-coder | `chezmoi-coder.yaml` |
| Shell script | shell-coder | `shell-coder.yaml` |
| General code / Python / CLI logic | coder | `coder.yaml` |
| Research / comparison / options | researcher | `researcher.yaml` |
| Read-only codebase mapping / structure | codebase-explorer | `codebase-explorer.yaml` |
| QA / audit / exit-condition verification | reviewer | `reviewer.yaml` |

## Loop state (`.cline/loops/current/`)

| File | Meaning |
|------|---------|
| `plan.md` | Written after brainstorm; read during plan/work/review |
| `plan-ready.md` | Written when planning complete; signals work can begin |
| `work-log.md` | Written during work; read during review |
| `review.md` | Written during review; signals loop closed |

All files cleared (archived to `compound.md`) when a loop closes.