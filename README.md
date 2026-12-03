# Cline Universal Agent Framework

A lean, focused AI agent development framework with a standard `AGENTS.md`, skills, subagents, and subagents — all universal so **cline** (primary), **opencode, Kilo, Claude Code, Qwen, or any agent that reads Markdown** can use it.

## What this is

A self-routing 4-phase loop that turns ad-hoc AI sessions into an auditable, repeatable process:

**brainstorm → plan → work → review → compound**

Each phase is a skill with defined exit conditions. Agents are auto-triggered by deliverable type — you never explicitly invoke them. All loop state lives hidden in `.cline/` — zero repo clutter. A project memory bank (auto-updated from loop learnings) remembers what the project is about, its architecture, and decisions made.

## Files

```
AGENTS.md              # self-routing constitution (root, uppercase)
.cline/
  skills/              # phase guidance: brainstorm/plan/work/review
  agents/              # native cline agents (auto-triggered via spawn_agent)
    researcher, codebase-explorer, coder, reviewer, chezmoi-coder, shell-coder
  memory/              # project memory bank (auto-updated from compound.md)
    project.md, architecture.md, decisions.md, session.md
  loops/
    compound.md        # per-loop learnings (feeds into memory bank)
    current/           # active loop state (cleared on loop close)
```

## How it works (cline auto-routing)

Cline reads `AGENTS.md` as standing instructions. On every turn, it inspects `.cline/loops/current/` and routes itself:

| Condition | Phase | What cline does |
|-----------|-------|-----------------|
| No `plan.md` | **Brainstorm** | Explore options, trade-offs, decision frame → write `plan.md` |
| `plan.md` exists, no `plan-ready.md` | **Plan** | Finalize scope, deliverables, exit conditions → write `plan-ready.md` |
| `plan-ready.md` exists | **Work** | Auto-trigger matching agent per deliverable → execute, verify, write `work-log.md` |
| `work-log.md` exists, no `review.md` | **Review** | Auto-trigger `reviewer` agent → audit, write `review.md`, append to `compound.md` |
| `review.md` exists | **Closed** | Update memory bank, clear `current/`, seed next brainstorm |

## Install (one-liner)

Clone this repo into your project root:

```bash
git clone https://github.com/noeltz/nlz-agents.git . && rm -rf .git && git init
```

That's it. `AGENTS.md` and `.cline/` are now in your repo. Cline will pick up `AGENTS.md` as standing instructions on the next session.

Or copy just the files you need:

```bash
curl -fsSL https://raw.githubusercontent.com/noeltz/nlz-agents/main/AGENTS.md -o AGENTS.md
mkdir -p .cline/skills .cline/agents .cline/memory .cline/loops/current
```

## How to use

1. **Start a session.** Cline reads `AGENTS.md` and auto-detects the phase.
2. **Don't invoke skills or agents by name.** Cline figures out what to do from filesystem state.
3. **Work through the loop.** brainstorm → plan → work → review. Cline auto-advances when exit conditions are self-verified.
4. **Loop closes.** Memory bank is updated, `current/` is cleared, next session starts clean.

## Examples to test the framework

### Example 1: Add a shell script

**Goal:** "Add a `scripts/healthcheck.sh` that verifies chezmoi state and reports status."

Expected trace:
1. **Brainstorm** — cline writes `.cline/loops/current/plan.md` with options (write script / skip / use existing tool).
2. **Plan** — cline writes `plan-ready.md` when scope, deliverables, and exit conditions (shellcheck passes, executable bit, runs without error) are defined.
3. **Work** — cline auto-triggers `shell-coder` agent via `spawn_agent`, creates `scripts/healthcheck.sh`, verifies, writes `work-log.md`.
4. **Review** — cline auto-triggers `reviewer` agent, audits exit conditions, writes `review.md`, appends to `compound.md`, updates memory bank, clears `current/`.

### Example 2: Add a chezmoi dotfile template

**Goal:** "Add a `.tmpl` template for `.gitconfig` with host-specific user.name."

Expected trace:
1. **Brainstorm** — cline may auto-trigger `codebase-explorer` to map existing template patterns.
2. **Plan** — cline writes `plan.md` + `plan-ready.md` with chezmoi-specific exit conditions (`chezmoi verify` clean, idempotent).
3. **Work** — cline auto-triggers `chezmoi-coder` agent, creates the template, verifies with `chezmoi apply --dry-run`.
4. **Review** — `reviewer` agent audits, memory bank updated (architecture.md + decisions.md), loop closes.

### Example 3: Second session (compounding)

After the first loop closes, `.cline/loops/current/` is empty. On the next session:
1. Cline reads `.cline/memory/project.md` (completed tasks), `.cline/memory/decisions.md` (ADR log), `.cline/memory/architecture.md` (code structure).
2. Cline starts a new Brainstorm with full project context — no context reset.

## Requirements

- **cline** (primary target) — discovers agents in `.cline/agents/` and invokes them via `spawn_agent`
- Any agent that reads Markdown (`AGENTS.md` at root) — opencode, Kilo, Claude Code, Qwen, etc.
- Zero dependencies, zero install beyond cloning the repo

## Domain

Optimized for **chezmoi GitHub repos** — Templates (`.tmpl`), Scripts (install/bootstrap), Generated dotfiles. Exit conditions are generic and adapt to any deliverable type.

---

*Universal by design: plain Markdown, zero dependencies, self-routing for cline via `.cline/loops/current/` state files.*