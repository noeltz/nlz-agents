# Plan — Bootstrap Script

## Goal
Add a `scripts/bootstrap.sh` that installs chezmoi and applies the dotfiles, idempotently.

## Chosen approach
Write a POSIX shell script that:
1. Checks if chezmoi is already installed (skips install if so).
2. Installs chezmoi via the official install script if missing.
3. Runs `chezmoi init` and `chezmoi apply` to deploy dotfiles.
4. Exits 0 on success, non-zero on failure.

Decision criterion: simplest universal shell script that passes shellcheck and runs without error.

## Scope
- **In:** `scripts/bootstrap.sh`, executable bit set, shellcheck clean.
- **Out:** chezmoi config customization, dotfile content, Python/CLI code.

## Deliverables
1. `scripts/bootstrap.sh` — executable shell script.

## Exit conditions (per deliverable)
- `scripts/bootstrap.sh`:
  - shellcheck passes (no warnings/errors).
  - Executable bit set (`chmod +x`).
  - Script runs without error (exit code 0).
  - Idempotent: running twice produces same result.
  - Portable shebang (`#!/usr/bin/env bash` or `#!/bin/sh`).

## Rollback
- Delete `scripts/bootstrap.sh`, revert any git changes.

## Subagent delegation
- `shell-coder` owns `scripts/bootstrap.sh`.
