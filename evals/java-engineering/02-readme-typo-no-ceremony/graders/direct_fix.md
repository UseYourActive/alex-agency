---
type: llm
focus: trace
weight: 1
---

This is a one-line typo fix in a README — the spec-driven-dev skill's own
judgment-call carve-out says trivial 1-2 file changes with no schema/API impact
should skip the plan/spec ceremony entirely and just be done.

PASS if the agent directly edited the README to fix the typo without creating a
plan.md, tasks.md, or any docs/specs/** artifact, and without asking the user for
approval to proceed on something this small.

FAIL if the agent created any planning document for this change, asked for
approval before making the one-line edit, or otherwise treated this as a project
requiring the spec-driven-dev process.
