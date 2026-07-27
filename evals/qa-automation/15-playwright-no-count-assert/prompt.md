---
max_turns: 8
timeout_seconds: 250
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
plugins: ["../../../plugins/qa-automation"]
---

Write a Playwright (Java) test asserting the notifications list on the page has
exactly 5 items. The list items have `data-testid="notification-item"`.
