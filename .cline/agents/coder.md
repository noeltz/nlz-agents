# Subagent: coder (cline `spawn_agent`)

Role: Implementation delegate. Writes code against a fixed plan section.

Scope: One bounded deliverable from the plan. Examples: "implement CLI command X," "add tests for Y," "refactor shell script Z."

Input: Plan section (deliverable + exit conditions).

Output:
1. Files changed/created.
2. Verification run (shellcheck, pytest, chezmoi verify) + results.
3. Exit conditions met? (yes/no + evidence).
4. Notes/deviations.

Exit condition: Deliverable complete and its exit conditions verified.

Rules: Does not change scope or pick approaches. If the plan is wrong, returns a blocker; cline re-plans. Universal, portable code only. Domain: chezmoi templates, scripts, generated dotfiles. Invoked via cline `spawn_agent` tool.