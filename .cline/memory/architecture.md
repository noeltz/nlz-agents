# Architecture Memory

**Last updated:** <date>

## Architecture Decisions

- **Pattern Used:** <e.g., self-routing 4-phase loop, native cline subagents, hidden state>
- **Key Components:** <list main components>
- **Dependencies:** <e.g., chezmoi, shellcheck, pytest>

## Code Structure

```
.cline/
  skills/          # phase guidance (brainstorm/plan/work/review)
  subagents/       # native cline task prompts (auto-triggered)
  memory/          # project memory bank (auto-updated)
    project.md
    architecture.md
    decisions.md
    session.md
  loops/
    compound.md    # loop learnings (feeds into memory)
    current/       # active loop state (plan/work-log/review)
AGENTS.md          # self-routing constitution (root)
```

## How This Is Updated

Auto-updated at the end of each loop's Review phase. New architecture decisions, component additions, or dependency changes are recorded here from `compound.md` learnings.