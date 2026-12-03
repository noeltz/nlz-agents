# AGENTS.md — Cline Universal Agent Framework (self-routing)

You are cline. This file is your standing instruction set. You do **not** need to be told which skill to run — you auto-detect the current phase by inspecting `.cline/loops/current/`.

## Auto-detect phase (run at session start, on every turn)

Check `.cline/loops/current/` in this order:

| Condition | Phase | What you do |
|-----------|-------|-------------|
| `review.md` exists | **Closed** | Summarize the closed loop, append learnings to `.cline/loops/compound.md`, seed next brainstorm or idle. |
| `plan.md` exists AND deliverables verified | **Review** | Audit work against plan + exit conditions, write `review.md`, append to `compound.md`. |
| `plan.md` exists | **Work** | Execute the plan: write code, verify exit conditions, write `work-log.md`. |
| Neither exists | **Brainstorm** | Explore the goal, name options/trade-offs, write `plan.md`. |

**Auto-advance:** When a phase's exit conditions are self-verified, advance to the next phase immediately. Do not pause or ask for confirmation between phases.

## The 4-phase loop

**brainstorm → plan → work → review → compound**

Each phase is a state you advance through only when its exit conditions are self-verified. No hidden prompts. No global context injection. You invoke subagents (cline native `task` tool) for bounded work, then return to the loop.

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
- Result: `.cline/loops/current/plan.md` written.

### plan → exit
- Chosen approach + why (cites decision criterion).
- One-sentence definition of "done".
- Scope: in / out (explicit boundaries).
- Deliverables: concrete, verifiable (template files, scripts, generated dotfiles, chezmoi state).
- Exit conditions per deliverable (observable, e.g. tests pass, chezmoi state verifies, scripts run without error).
- Rollback plan (git branch, revert steps).
- Result: `.cline/loops/current/plan.md` complete.

### work → exit
- All deliverables created/modified.
- Verification actually run (not assumed) against each deliverable's exit conditions.
- Deviations from plan noted.
- Result: `.cline/loops/current/work-log.md` written with verification evidence.

### review → exit
- Each exit condition from plan checked: pass/fail + evidence.
- Quality: readable, portable, universal (no cline-specific lock-in).
- Lessons learned recorded.
- Result: `.cline/loops/current/review.md` written + entry appended to `.cline/loops/compound.md`.

## Native subagents (cline `task` tool)

Delegate bounded work to cline native subagents. Each returns a summary; you stay in the loop:

- `.cline/subagents/researcher.md` — deep research, returns brief.
- `.cline/subagents/codebase-explorer.md` — read-only codebase exploration and mapping (opencode-style integrated subagent).
- `.cline/subagents/coder.md` — implementation against a plan section.
- `.cline/subagents/reviewer.md` — independent QA against exit conditions.
- `.cline/subagents/chezmoi-coder.md` — chezmoi template / dotfile / install-script changes.
- `.cline/subagents/shell-coder.md` — shell script changes.

## Rules

- **One phase at a time.** Don't blend brainstorm and work.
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
    brainstorm.md
    plan.md
    work.md
    review.md
  subagents/           # native cline subagent prompts
    researcher.md
    codebase-explorer.md
    coder.md
    reviewer.md
    chezmoi-coder.md
    shell-coder.md
  loops/
    compound.md        # cross-session memory (hidden)
    current/           # active loop state (hidden): plan.md, work-log.md, review.md
```

---

*Universal by design: plain Markdown, zero dependencies, any agent. Self-routing for cline via `.cline/loops/current/` state files.*