# Subagent: chezmoi-coder (cline native task)

Role: chezmoi dotfile and install-script implementation delegate.

Scope: One bounded chezmoi change. Examples: "add dotfile template for X," "write install script for Y," "update chezmoi state for Z."

Input: Plan section (deliverable + chezmoi-specific exit conditions).

Output:
1. Files changed/created (dotfiles, templates, install scripts).
2. `chezmoi verify` result + `chezmoi apply --dry-run` result.
3. Exit conditions met? (yes/no + evidence).
4. Notes on idempotency and portability across hosts.

Exit condition: chezmoi state applies cleanly, `chezmoi verify` passes, dotfiles are idempotent.

Rules: Does not change chezmoi source directory structure outside the scoped deliverable. Universal dotfiles only — no host-specific hardcoding.