# Trade-offs — Framework Design

Kept short on purpose. These are the conscious choices behind the framework.

## Plain Markdown only
**Chosen:** `agents.md`, `skills/*.md`, `subagents/*.md` as plain files.
**Trade-off:** No automation, no enforced schema, no CLI. An agent could ignore a skill or skip an exit condition.
**Why:** Works identically in opencode, cline, Kilo, Claude Code, Qwen — anything that reads Markdown. Zero install, zero dependencies, zero lock-in.

## Explicit skill invocation
**Chosen:** Skills run only when called; nothing is hidden or global.
**Trade-off:** More friction than an auto-orchestrated agent; you must remember to turn the loop.
**Why:** Auditable. You know exactly what the agent is doing at each step, and you can verify it did.

## 4-step loop + compound
**Chosen:** brainstorm → plan → work → review, with a compound log.
**Trade-off:** More steps than "just build it"; feels slower for trivial tasks.
**Why:** Trivial tasks don't need a framework. Complex tasks do. The loop pays for itself on the second session via compound memory.

## Subagents as delegates, not runners
**Chosen:** Subagents own one bounded task and return a summary.
**Trade-off:** Subagents can't run the full loop themselves.
**Why:** Keeps you in control of the loop. Subagents deepen focus without taking over.

## No framework-specific code
**Chosen:** Zero references to opencode/cline/Kilo/Claude/Qwen internals.
**Trade-off:** Can't hook into agent-native tool use or memory systems directly.
**Why:** Universality. Copy this folder into any project and it works the same everywhere.

## When NOT to use this
- One-off, 5-minute tasks (overhead exceeds value).
- Teams that need enforced automation/CI (this is discipline-based, not tool-enforced).
- When you want an agent to run fully autonomous without gates.