# agents.md — Universal Lean Agent Framework

Purpose: a single, agent-agnostic standard that turns ad-hoc AI sessions into an auditable 4-step loop. Works with **opencode, cline, Kilo, Claude Code, Qwen, or any agent that reads Markdown**. No code to install. No hidden prompts. No global context injection.

## The Loop

**brainstorm → plan → work → review → (compound)**

Each step is a **skill** with a defined scope and an explicit **exit condition**. You invoke a skill when you want it. When the exit condition is met, the loop turns.

| Step | Skill | Job | Exit Condition |
|------|-------|-----|----------------|
| 1 | `skills/brainstorm.md` | Diverge. Explore goals, options, trade-offs, risks. | Options enumerated; trade-offs named; decision framed. |
| 2 | `skills/plan.md` | Converge. Pick a path, define scope, write the contract. | Plan has goal, scope, deliverables, exit conditions, rollback. |
| 3 | `skills/work.md` | Execute. Write code, run tests, verify against the plan. | All deliverables done; tests pass; plan exit conditions met. |
| 4 | `skills/review.md` | Audit. Reflect, verify, log learnings, close the loop. | Review recorded; compound file updated; next loop seeded. |

## How to use it

1. **Start a session**: read `agents.md`, then invoke `skills/brainstorm.md` for the current goal.
2. **Work through the loop**: invoke each skill in order. A skill's output is the next skill's input.
3. **Subagents**: delegate a bounded task to a `subagents/*.md` persona when you need deep focus (research, code, review). Subagents return a summary; you stay in the loop.
4. **Compound**: after each loop, append learnings to `loops/compound.md` so the next session starts smarter.

## Rules

- **Explicit invocation only.** Skills run when called, never silently.
- **One skill at a time.** Don't blend brainstorm and work.
- **Exit conditions are mandatory.** If you can't state the exit condition, you're not done with the step.
- **Subagents are scoped.** A subagent owns one bounded task and returns a summary — it does not run the whole loop.
- **Plain Markdown only.** Everything here is readable by any agent; nothing is framework-specific.

## Files

```
agents.md            # this file — the constitution
skills/
  brainstorm.md      # step 1: diverge
  plan.md            # step 2: converge + contract
  work.md            # step 3: execute + verify
  review.md          # step 4: audit + close
subagents/
  researcher.md      # deep research delegate
  coder.md           # implementation delegate
  reviewer.md        # QA / audit delegate
loops/
  compound.md        # compounding memory across sessions (create on first use)
```

---
*Universal by design: plain Markdown, zero dependencies, any agent.*