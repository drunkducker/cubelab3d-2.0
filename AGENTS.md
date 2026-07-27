# CubeLabs3D 2.0 — Agent Workflow

## Repository boundary

- Work in `drunkducker/cubelab3d-2.0` for modernization and experiments.
- Treat `drunkducker/cubelabs3d` as the stable production reference unless the user explicitly requests a production change.
- Never deploy, merge, or push to production as an incidental part of a review or QA task.

## gstack pilot

When gstack is installed for the active coding agent, use its workflow for substantial work:

1. Think: `/office-hours` for unclear product requests.
2. Plan: `/autoplan`, then `/plan-eng-review` for shared architecture changes.
3. Build: implement the approved scope using existing engines and components.
4. Review: `/review` on the changed branch.
5. Test: `/qa-only` first; use `/qa` only when branch fixes are authorized.
6. Ship: `/ship` only with explicit user approval.
7. Reflect: `/retro` after a meaningful release or failed approach.

For OpenAI Codex CLI, install gstack on the developer machine with:

```bash
git clone --single-branch --depth 1 https://github.com/garrytan/gstack.git ~/gstack
cd ~/gstack && ./setup --host codex
```

Then begin a task with a direct instruction such as:

```text
Load gstack. Run /review on the current branch. Do not modify files, push, merge, or deploy.
```

## CubeLabs3D engineering guardrails

- Read current project notes and relevant tests before editing.
- Reuse shared puzzle, rendering, camera, interaction, persistence, and UI plumbing.
- Do not create a separate architecture for one puzzle when an existing engine can be extended.
- Compare behavior against the 3x3, 4x4, and Kilominx reference implementations.
- Test movement sequences beyond three moves, animation completion, save/load, share/send, undo, reset, scramble, resize, touch input, and keyboard input.
- Keep living documentation synchronized with meaningful implementation changes, but avoid creating redundant Markdown files.
