# CubeLabs3D 2.0 — Claude Code Instructions

## gstack (recommended pilot)

This repository is piloting [gstack](https://github.com/garrytan/gstack) for AI-assisted planning, review, QA, investigation, and release workflows.

Install it globally for Claude Code:

```bash
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/.claude/skills/gstack
cd ~/.claude/skills/gstack && ./setup --team
```

Use gstack deliberately rather than for every trivial edit:

- `/office-hours` and `/autoplan` before major product or architecture work.
- `/plan-eng-review` before changing shared puzzle-engine plumbing.
- `/review` after implementation.
- `/qa-only` for read-only browser regression testing.
- `/qa` only on a dedicated branch when fixes are allowed.
- `/investigate` for failures whose root cause is not yet proven.
- `/ship` only after tests pass and the user explicitly approves publishing.

For the initial pilot, do not make gstack mandatory and do not add enforcement hooks. Do not edit or deploy `drunkducker/cubelabs3d`; all gstack experiments belong in `drunkducker/cubelab3d-2.0`.

Before changing a puzzle, read the existing shared engines, tests, and living documentation. Prefer shared hierarchical plumbing over puzzle-specific duplicate systems. Preserve consistent movement speed, camera behavior, controls, save/load, share/send, undo, reset, scramble, responsive layout, and accessibility across puzzles.
