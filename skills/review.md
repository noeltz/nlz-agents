# Skill: review — Step 4 (Audit + Close)

**Purpose:** Audit the work against the plan, reflect on what happened, and close the loop.

**When to invoke:** After work reports all exit conditions met.

**Input:** A work log (from `skills/work.md`) and the original plan.

**Output:** A review record containing:
1. **Verification** — did each exit condition pass? (yes/no + evidence)
2. **Quality check** — does the work meet the standard? (tests, readability, universality)
3. **Lessons learned** — what went well, what to avoid next time.
4. **Compound entry** — a short note to append to `loops/compound.md`.
5. **Loop status** — closed, or needs another loop (with what remains).

**Exit condition:** Review recorded, compound file updated, and the loop is marked closed (or the next loop is seeded).

**Guardrails:**
- Be honest about failures — an unreviewed failure compounds into hidden tech debt.
- Do not start new work here; if more work is needed, that's a new loop.
- Review is a gate, not a rubber stamp.

**Next:** either close the loop, or start a new loop at `skills/brainstorm.md` for remaining work.