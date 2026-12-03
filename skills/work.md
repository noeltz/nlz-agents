# Skill: work — Step 3 (Execute)

**Purpose:** Execute the plan: write code, run tests, verify against exit conditions.

**When to invoke:** After a plan exists with deliverables and exit conditions.

**Input:** A plan (from `skills/plan.md`).

**Output:** Completed deliverables plus a work log:
1. **What was done** — files changed/created, commands run.
2. **Verification results** — tests run, exit conditions checked (pass/fail).
3. **Deviations** — anything that differed from the plan, and why.
4. **Blockers** — anything that stopped progress (if any).

**Exit condition:** All deliverables complete and all exit conditions verified as met.

**Guardrails:**
- Do not revisit scope or pick a new approach here — that's plan/territory. If you want to change the plan, go back to `skills/plan.md`.
- Run the actual verification (tests, build, lint) — don't assume it works.
- Keep changes minimal and scoped to the deliverables.

**Next:** invoke `skills/review.md` with this work log as input.