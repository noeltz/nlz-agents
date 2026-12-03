#!/usr/bin/env bash
set -euo pipefail

# bootstrap.sh — Install chezmoi and apply dotfiles. Idempotent.

CHEZMOI_INSTALL_URL="https://chezmoi.io/get"

# 1. Check if chezmoi is already installed
if command -v chezmoi >/dev/null 2>&1; then
    echo "chezmoi already installed: $(chezmoi --version)"
else
    echo "Installing chezmoi..."
    sh -c "$(curl -fsSL "$CHEZMOI_INSTALL_URL")" -- -b "$HOME/.local/bin"
    export PATH="$HOME/.local/bin:$PATH"
fi

# 2. Verify chezmoi is available
if ! command -v chezmoi >/dev/null 2>&1; then
    echo "ERROR: chezmoi not found after installation" >&2
    exit 1
fi

# 3. Initialize and apply dotfiles (idempotent)
echo "Applying dotfiles with chezmoi..."
chezmoi init --apply

echo "Bootstrap complete."
