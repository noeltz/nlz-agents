# Decision Log

**Last updated:** <date>

Decisions are recorded in ADR-style format:

## Decision Template

### <Date> — <Decision Title>

**Status:** Accepted / Proposed / Superseded

**Context:** <what problem or situation led to this decision>

**Decision:** <what was decided>

**Rationale:** <why this was chosen over alternatives>

**Alternatives Considered:** <what else was looked at and why it was rejected>

**Consequences:** <positive and negative outcomes of this decision>

---

## Decisions

### 2026-12-03 — Use uppercase `AGENTS.md` at repo root

**Status:** Accepted

**Context:** Need a single constitution file that cline reads as standing instructions. cline, opencode, and Claude Code all use `AGENTS.md` (uppercase) convention.

**Decision:** Use `AGENTS.md` (uppercase) at repo root as the self-routing constitution.

**Rationale:** Uppercase `AGENTS.md` is the emerging cross-agent standard (confirmed via GitHub research across cline, rustunnel, cmake-toolset, and others). Works on case-sensitive filesystems.

**Alternatives Considered:** lowercase `agents.md` — rejected because it doesn't match the cline/opencode/Claude Code convention and collides on case-insensitive filesystems.

**Consequences:** + Universal compatibility with cline/opencode/Claude Code. - Filesystem case-sensitivity matters on Linux (must use exact uppercase).

### 2026-12-03 — Hidden loop state in `.cline/`

**Status:** Accepted

**Context:** Loop state files (plan/work-log/review) shouldn't clutter the repo.

**Decision:** Store all active loop state in `.cline/loops/current/` (hidden directory).

**Rationale:** Keeps the repo clean — only actual project code (scripts, dotfiles, templates) is visible. Memory bank files also hidden in `.cline/memory/`.

**Alternatives Considered:** Visible `loop/` directory at root — rejected because it adds repo clutter.

**Consequences:** + Clean repo, no clutter. - Loop state not directly visible with `git status` at root (must look in `.cline/`).

### 2026-12-03 — Auto-trigger subagents by deliverable type

**Status:** Accepted

**Context:** User wants subagents and skills triggered automatically without explicit calling.

**Decision:** Cline reads each deliverable in `plan.md`, matches it to a subagent type (chezmoi-coder, shell-coder, coder, reviewer, researcher, codebase-explorer), and invokes it via cline native `task` tool.

**Rationale:** Removes friction — user never needs to `@` a subagent or skill. The framework self-drives.

**Alternatives Considered:** Manual subagent invocation — rejected because it requires user knowledge of subagent names and breaks the self-routing design.

**Consequences:** + Zero user friction, self-driving loop. - Cline must correctly classify deliverable types.

---

**How This Is Updated**

Auto-updated at the end of each loop's Review phase. New decisions made during the loop are added here in ADR format, sourced from `compound.md` learnings.