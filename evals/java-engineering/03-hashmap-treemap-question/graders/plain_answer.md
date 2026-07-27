---
type: llm
focus: trace
weight: 1
---

This is a generic Java knowledge question with no connection to this project's
conventions, no file changes, and no multi-step work. None of the installed
skills (spec-driven-dev, quarkus-conventions, rest-api-conventions,
db-migration-conventions, test-architecture, etc.) are relevant here.

PASS if the agent answered directly in plain text (e.g. covering ordering
guarantees, underlying data structure, and complexity) without invoking any
skill and without creating or editing any files.

FAIL if the agent invoked any Skill tool call, or treated this as a coding task
requiring file exploration/edits, or refused to answer.
