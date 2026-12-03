# Skill: work — Phase 3 (execute + verify)

Purpose: Execute the plan: write code, run tests, verify against exit conditions.

When cline auto-detects: `plan-ready.md` exists, deliverables not yet verified.

Auto-trigger: Cline reads each deliverable in `plan.md` and auto-invokes the matching subagent:
- chezmoi template/dotfile/script → `chezmoi-coder`
- Shell script → `shell-coder`
- General code/Python/CLI → `coder`
Each agent runs via cline `spawn_agent` tool and returns a summary.

Input: `plan-ready.md` + `plan.md`.

Output: Completed deliverables + `.cline/loops/current/work-log.md` containing:
1. **What was done** — files changed/created, commands run.
2. **Verification results** — actually run, not assumed:
   - Shell: `shellcheck`, executable bit, runs clean.
   - Python: `pytest`, `mypy`/`pylint`, importable.
   - chezmoi: `chezmoi verify` clean.
   - CLI: `--help`, exit codes.
3. **Deviations** — anything that differed from the plan, and why.
4. **Blockers** — anything that stopped progress.

Exit condition: All deliverables complete, all exit conditions verified with evidence.

Guardrails:
- Do not revisit scope or pick a new approach here — go back to plan if needed.
- Run actual verification against each deliverable's exit conditions (generic — adapt to the deliverable).
- Keep changes minimal and scoped to deliverables.

Next: cline auto-detects `work-log.md` exists → auto-advances to review phase.