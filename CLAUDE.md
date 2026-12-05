# CLAUDE.md

## Project

Tom Riddle's Diary: a web app where an AI tutor helps kids solve linear equations. The full product description is in
`description.en.md` (English) and `description.md`. Read it before writing a spec.

- **tldraw 3** (free version) for the infinite canvas the student writes on. It is the whole UI.
- **ElevenLabs** for Tom's voice.
- Tom Riddle's diary is the way in: it opens with an animation onto the canvas. Each session is a new canvas, and its
  pages are past sessions. The designers are building its design system step by step.
- A demo: no accounts, no server for data. Everything is stored locally, in a database on the device. The only server
  part is a small function that keeps the API keys out of the browser; it stores nothing.

There is no application code yet. Add build, test and run commands here when they exist.

## Every code change goes through Spec Kit + Ponytail (mandatory)

No code is written outside this flow: not new features, not bug fixes, not refactors.

1. **Specify:** `/speckit-specify <what and why>` creates `specs/NNN-name/spec.md`. Use `/speckit-clarify` if
   something is unclear. **Stop here until the user approves the spec.**
2. **Plan:** `/speckit-plan`. Apply Ponytail to the design: the smallest one that meets the spec fully. No speculative
   layers, options, config or dependencies. **Stop here until the user approves the plan.**
3. **Tasks:** `/speckit-tasks`. Run `/speckit-analyze` to check that the spec, plan and tasks agree.
4. **Implement:** `/speckit-implement`, written under Ponytail (level `full`).
5. **Review:** `/ponytail-review` on the change before it is committed.

These are the gates in `.specify/workflows/speckit/workflow.yml`.

**More work on a feature that exists** (a fix, a change, something missed): update its `spec.md`, then run
`/speckit-converge` to add the work to `tasks.md` as open tasks. Then run `/speckit-implement`.

### Ponytail

The Ponytail plugin is turned on in `.claude/settings.json`, and every session starts at level `full`. It applies to
every step above, not only to code: specs, plans and tasks stay as small as the request allows. Do not turn it off
while working on code. Record any shortcut with a `shortcut: <the limit>, <when to upgrade>` comment. `/ponytail-debt`
lists them.

### Enforcement

`.claude/hooks/require-speckit.sh` runs before every Edit, Write, MultiEdit and NotebookEdit. Outside `specs/`,
`.specify/`, `.claude/` and `*.md` files, it blocks the edit unless the current feature (`.specify/feature.json`) has
`spec.md`, `plan.md` and `tasks.md` with at least one open `- [ ]` task. Self-check:
`bash .claude/hooks/require-speckit.test.sh`.

The hook cannot see shell commands. Never write code through Bash (`sed -i`, heredocs, `cp`, generators) to get
around it, and never edit or turn off the hook to get past a block. If it blocks you, run the missing Spec Kit step.
