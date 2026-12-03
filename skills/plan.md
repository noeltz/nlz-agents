# Skill: plan — Step 2 (Converge)

**Purpose:** Pick one path, define scope, and write an explicit contract with exit conditions.

**When to invoke:** After brainstorm, once options and trade-offs are named.

**Input:** A brainstorm note (from `skills/brainstorm.md`).

**Output:** A plan containing:
1. **Chosen approach** — which option, and why (cite the decision frame).
2. **Goal** — one sentence of what "done" means.
3. **Scope (in / out)** — explicit boundaries so scope can't creep.
4. **Deliverables** — concrete, verifiable outputs (files, tests, docs).
5. **Exit conditions** — the test that proves each deliverable is done.
6. **Rollback** — how to undo if this fails (git branch, revert steps).
7. **Subagent delegation** — which subagent (if any) owns which deliverable.

**Exit condition:** The plan has goal, scope, deliverables, exit conditions, and rollback. Anyone (or any agent) could execute it without asking you more questions.

**Guardrails:**
- Plan small enough to finish in one loop; split big work into multiple loops.
- Exit conditions must be observable (tests pass, file exists, review signed off).
- Keep the plan universal — no agent-specific assumptions.

**Next:** invoke `skills/work.md` with this plan as input.