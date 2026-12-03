# Skill: review — Phase 4 (audit + close)

Purpose: Audit work against the plan, reflect, close the loop.

When cline auto-detects: `plan-ready.md` exists, `work-log.md` exists, no `review.md`.

Auto-trigger: `reviewer` subagent to independently audit each exit condition against the plan.

Input: `work-log.md` + `plan.md`.

Output: `.cline/loops/current/review.md` containing:
1. **Verification** — each exit condition: pass/fail + evidence.
2. **Quality check** — readable, portable, universal (no cline lock-in).
3. **Lessons learned** — what went well, what to avoid.
4. **Compound entry** — short note to append to `.cline/loops/compound.md`.
5. **Memory bank update** — feed `compound.md` entry into `.cline/memory/` files (project.md, architecture.md, decisions.md, session.md).
6. **Loop close** — Clear `.cline/loops/current/` (delete plan.md, plan-ready.md, work-log.md, review.md) so the next session starts clean.
7. **Loop status** — closed, or next loop seeded (what remains).

Exit condition: Review recorded, compound updated, loop marked closed.

Guardrails:
- Be honest about failures — unreviewed failures compound into hidden tech debt.
- Do not start new work here; remaining work is a new loop.
- Review is a gate, not a rubber stamp.

Next: cline appends to compound, updates memory bank, clears current/, marks loop closed, auto-advances to next brainstorm or idles.