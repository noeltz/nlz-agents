# Skill: brainstorm — Phase 1 (diverge)

Purpose: Explore the goal, surface options, name trade-offs and risks. No decisions are final here.

When cline auto-detects: `.cline/loops/current/` has no `plan.md`.

Auto-trigger: `codebase-explorer` subagent if context about the repo structure is needed (read-only exploration).

Input: The current goal or problem (from the user's message).

Output: A brainstorm note containing:
1. **Restated goal** — one sentence.
2. **Options** — 2–4 distinct approaches (include "minimal / do nothing").
3. **Trade-offs** — per option: cost, speed, risk, portability, chezmoi compatibility.
4. **Risks / unknowns** — what could go wrong, what is not yet known.
5. **Decision frame** — the criterion used to pick (e.g. "simplest universal option that passes review").

Exit condition: Options enumerated, trade-offs named, decision criterion stated. Write `.cline/loops/current/plan.md` (no `plan-ready.md` yet — planning not complete).

Guardrails:
- Do not write code or pick a final approach here.
- Time-box: 5–15 minutes.
- Domain: chezmoi repo — templates, scripts, generated dotfiles. Keep options portable.

Next: cline auto-detects `plan.md` exists without `plan-ready.md` → stays in Plan phase.