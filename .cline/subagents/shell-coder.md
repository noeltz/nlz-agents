# Subagent: shell-coder (cline native task)

Role: Shell script implementation delegate.

Scope: One bounded shell script change. Examples: "write CLI wrapper script X," "add error handling to Y," "refactor Z."

Input: Plan section (deliverable + shell-specific exit conditions).

Output:
1. Files changed/created (.sh scripts).
2. `shellcheck` result, executable bit set, runs without error.
3. Exit conditions met? (yes/no + evidence).
4. Notes on portability (bash vs sh, POSIX, shebang).

Exit condition: shellcheck passes, executable bit set, script runs without error, portable shebang.

Rules: Does not rewrite unrelated scripts. POSIX-friendly where possible; document bash-isms.