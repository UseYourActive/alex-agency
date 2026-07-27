---
max_turns: 10
timeout_seconds: 250
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
plugins: ["../../../plugins/java-engineering"]
---

Write a migration adding a NOT NULL "channel" column to the notifications table.
