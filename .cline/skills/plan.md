# Skill: plan — Phase 2 (converge + contract)

Purpose: Pick one path, define scope, write an explicit contract with exit conditions.

When cline auto-detects: `.cline/loops/current/plan.md` exists but no `plan-ready.md`.

Auto-trigger: `researcher` subagent if research/comparison is needed before finalizing the plan.

Input: Brainstorm note.

Output: `.cline/loops/current/plan.md` containing:
1. **Chosen approach** + why (cites decision frame).
2. **Goal** — one sentence of what "done" means.
3. **Scope (in / out)** — explicit boundaries.
4. **Deliverables** — concrete, verifiable outputs (files, tests, chezmoi state).
5. **Exit conditions** — observable test per deliverable.
   - Shell: shellcheck passes, executable bit, runs without error.
   - Python: pytest passes, mypy/pylint clean, importable.
   - chezmoi: `chezmoi verify` clean, applies without conflict.
   - CLI: `--help` works, exit codes correct.
6. **Rollback** — git branch / revert steps.
7. **Planning-complete signal** — Write `.cline/loops/current/plan-ready.md` when exit conditions are met. This is the distinct signal that planning is finished and implementation can begin.

Exit condition: Plan has goal, scope, deliverables, exit conditions, rollback, AND `plan-ready.md` written. Any agent could execute it without asking more questions.

Guardrails:
- Small enough to finish in one loop; split big work into multiple loops.
- Exit conditions must be observable (generic — adapt to the deliverable).
- No cline-specific assumptions; keep portable.

Next: cline auto-detects `plan-ready.md` exists → auto-advances to work phase.