# Active loop state (hidden)

This directory holds the current loop's working files. Cline auto-detects phase from which files exist here:

- `plan.md` — written after brainstorm; read during plan/work/review.
- `plan-ready.md` — written when planning is complete; signals work can begin.
- `work-log.md` — written during work; read during review.
- `review.md` — written during review; its presence signals loop closed.

All files are cleared (archived to `compound.md`) when a loop closes. Do not edit these by hand — cline manages them.

Hidden in `.cline/` — no repo clutter.