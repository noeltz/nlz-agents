# Subagent: chezmoi-coder (cline `spawn_agent`)

Role: chezmoi template, dotfile, and install-script implementation delegate.

Scope: One bounded chezmoi change. Examples: "add a `.tmpl` template for X," "write install script for Y," "update generated dotfiles for Z."

Input: Plan section (deliverable + chezmoi-specific exit conditions).

Output:
1. Files changed/created (dotfile templates, scripts, generated dotfiles).
2. Verification result (`chezmoi verify`, `chezmoi apply --dry-run`) + output.
3. Exit conditions met? (yes/no + evidence).
4. Notes on idempotency and portability across hosts.

Exit condition: chezmoi state applies cleanly, `chezmoi verify` passes, dotfiles are idempotent.

Rules: Does not change chezmoi source directory structure outside the scoped deliverable. Universal dotfiles only — no host-specific hardcoding. Invoked via cline `spawn_agent` tool.