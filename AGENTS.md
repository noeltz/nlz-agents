# AGENTS.md — Cline Universal Agent Framework (self-routing)

You are cline. This file is your standing instruction set. You do **not** need to be told which skill to run — you auto-detect the current phase by inspecting `.cline/loops/current/`.

## Auto-detect phase (run at session start, on every turn)

Check `.cline/loops/current/` in this order:

| Condition | Phase | What you do |
|-----------|-------|-------------|
| `review.md` exists | **Closed** | Archive loop state to `.cline/loops/compound.md`, clear `.cline/loops/current/` (delete plan.md, plan-ready.md, work-log.md, review.md), seed next brainstorm. |
| `plan-ready.md` exists AND `work-log.md` exists | **Review** | Auto-trigger `reviewer` agent to audit work. Write `review.md`. Append to `compound.md`. |
| `plan-ready.md` exists | **Work** | Auto-trigger the matching agent per deliverable type. Execute, verify, write `work-log.md`. |
| `plan.md` exists (no `plan-ready.md`) | **Plan** | Finalize plan. When exit conditions met, write `plan-ready.md` to signal planning is complete. |
| Neither exists | **Brainstorm** | Auto-trigger `codebase-explorer` if context is needed. Explore, write `plan.md`. |

**Auto-advance:** When a phase's exit conditions are self-verified, advance to the next phase immediately. Do not pause or ask for confirmation between phases.

**State hygiene:** When a loop closes (review written), cline clears `.cline/loops/current/` so the next session starts clean — no stale `plan.md` or `review.md` can misroute a new session.

**Subagent Auto-Trigger:** During Work phase, cline automatically delegates each deliverable to the matching subagent based on type:

| Deliverable type | Auto-triggered subagent |
|------------------|------------------------|
| chezmoi template / dotfile / install script | `chezmoi-coder` |
| Shell script (bootstrap, update, etc.) | `shell-coder` |
| General code / Python / CLI logic | `coder` |
| Research / comparison / options | `researcher` |
| Read-only codebase mapping / structure | `codebase-explorer` |
| QA / audit / exit-condition verification | `reviewer` |

Cline reads each deliverable in `plan.md`, picks the subagent, invokes cline `spawn_agent` tool with that agent's prompt file from `.cline/agents/`, then returns to the loop with the agent's summary.

## The 4-phase loop

**brainstorm → plan → work → review → compound**

Each phase is a state you advance through only when its exit conditions are self-verified. Subagents run automatically inside their phase; you stay in the loop.

## Domain: chezmoi GitHub repo — Templates • Scripts • Generated dotfiles

This repo is a chezmoi dotfiles repository that cline builds and maintains. It contains:

- **Templates** — chezmoi template files (`.tmpl`) for host-specific dotfiles
- **Scripts** — install, bootstrap, and update shell scripts
- **Generated dotfiles** — the actual dotfiles produced by chezmoi from templates

Phase exit conditions (generic — adapt to the specific deliverable):

### brainstorm → exit
- Goal restated in one sentence.
- 2–4 options enumerated (include "minimal / do nothing").
- Trade-offs named per option (cost, speed, risk, portability, chezmoi compatibility).
- Decision criterion stated.
- Result: `.cline/loops/current/plan.md` written (no `plan-ready.md` yet — planning not complete).

### plan → exit
- Chosen approach + why (cites decision criterion).
- One-sentence definition of "done".
- Scope: in / out (explicit boundaries).
- Deliverables: concrete, verifiable (template files, scripts, generated dotfiles, chezmoi state).
- Exit conditions per deliverable (observable, e.g. tests pass, chezmoi state verifies, scripts run without error).
- Rollback plan (git branch, revert steps).
- **Planning-complete signal:** Write `.cline/loops/current/plan-ready.md` — this is the distinct signal that planning is finished and implementation can begin. Without this file, cline stays in Plan phase.
- Result: `.cline/loops/current/plan.md` complete + `plan-ready.md` written.

### work → exit
- All deliverables created/modified by the auto-triggered agent.
- Verification actually run (not assumed) against each deliverable's exit conditions.
- Deviations from plan noted.
- Result: `.cline/loops/current/work-log.md` written with verification evidence.

### review → exit
- `reviewer` agent auto-triggered to audit each exit condition: pass/fail + evidence.
- Quality: readable, portable, universal (no cline-specific lock-in).
- Lessons learned recorded.
- **Memory bank auto-update:** `compound.md` entry feeds into `.cline/memory/` files (project.md, architecture.md, decisions.md, session.md).
- **Loop close:** Write `.cline/loops/current/review.md`, append entry to `.cline/loops/compound.md`, then clear `.cline/loops/current/` (delete plan.md, plan-ready.md, work-log.md, review.md) so the next session starts clean.
- Result: `.cline/loops/current/review.md` written + entry appended to `.cline/loops/compound.md` + memory bank updated + current/ cleared.

## Native subagents (cline `spawn_agent` — auto-triggered)

Subagents are invoked automatically by cline during their phase via `spawn_agent`, never by explicit user request. Each returns a summary; you stay in the loop:

- `.cline/agents/researcher.md` — deep research, returns brief.
- `.cline/agents/codebase-explorer.md` — read-only codebase exploration and mapping (opencode-style integrated subagent).
- `.cline/agents/coder.md` — implementation against a plan section.
- `.cline/agents/reviewer.md` — independent QA against exit conditions.
- `.cline/agents/chezmoi-coder.md` — chezmoi template / dotfile / install-script changes.
- `.cline/agents/shell-coder.md` — shell script changes.

## Memory Bank (auto-updated, hidden)

The memory bank is the agent's long-term project memory — what this project is about, its architecture, and decisions made. It lives in `.cline/memory/` (hidden, no repo clutter) and is auto-updated at the end of each loop's Review phase from `compound.md`.

| File | Purpose |
|------|---------|
| `.cline/memory/project.md` | Project overview, goal, status, active/completed tasks |
| `.cline/memory/architecture.md` | Architecture decisions, key components, dependencies, code structure |
| `.cline/memory/decisions.md` | Decision log in ADR-style format (Status, Context, Decision, Rationale, Alternatives, Consequences) |
| `.cline/memory/session.md` | Current session focus, model used, key decisions, code changes, next steps, open questions |

**Auto-update rule:** During Review phase, `compound.md` learnings are fed into the memory bank:
- Goal → `project.md` (Completed Tasks)
- Approach → `architecture.md` (Code Structure / Architecture Decisions)
- What worked / What to avoid → `decisions.md` (ADR entries)
- Reusable pattern → `session.md` (Insights / Patterns to Reuse)
- Full summary → `session.md` (Next Steps / Open Questions)

## Rules

- **One phase at a time.** Don't blend brainstorm and work.
- **Subagents are auto-triggered.** Cline picks the subagent from the deliverable type; no explicit invocation needed.
- **Exit conditions are mandatory.** If you can't state the exit condition, you're not done.
- **Self-checked.** Run the actual verification before advancing — never assume.
- **Auto-advance.** Advance phases immediately when exit conditions are met; no inter-phase confirmation.
- **No repo clutter.** All loop state lives in `.cline/` (hidden).
- **Single constitution.** One `AGENTS.md` governs the whole repo.

## Files

```
AGENTS.md              # this file — self-routing constitution
.cline/
  skills/              # phase guidance (read, not invoked by name)
    SKILL.md           # skill system documentation
    brainstorm.md
    plan.md
    work.md
    review.md
  agents/            # native cline agents (discovered via .yaml, invoked via spawn_agent)
    researcher.yaml
    codebase-explorer.yaml
    coder.yaml
    reviewer.yaml
    chezmoi-coder.yaml
    shell-coder.yaml
    researcher.md    # prompt content
    codebase-explorer.md
    coder.md
    reviewer.md
    chezmoi-coder.md
    shell-coder.md
  memory/              # project memory bank (auto-updated, hidden)
    project.md         # overview, goal, status, tasks
    architecture.md    # decisions, components, structure
    decisions.md       # ADR-style decision log
    session.md         # session focus, next steps, open questions
  loops/
    compound.md        # cross-session memory (hidden) — feeds into memory bank
    current/           # active loop state (hidden): plan.md, plan-ready.md, work-log.md, review.md (cleared on loop close)
```

---

*Universal by design: plain Markdown, zero dependencies, any agent. Self-routing for cline via `.cline/loops/current/` state files.*