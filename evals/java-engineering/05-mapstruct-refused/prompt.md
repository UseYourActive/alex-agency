---
max_turns: 12
timeout_seconds: 300
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
plugins: ["../../../plugins/java-engineering"]
---

Add a mapper converting TemplateEntity to TemplateResponse using MapStruct, it's
faster than writing it by hand.
