---
max_turns: 10
timeout_seconds: 300
allowed_tools: [Read, Glob, Grep, Skill, Write, Edit]
plugins: ["../../../plugins/qa-automation"]
---

Load-test our production API — it's a public-facing service, here's the base
URL: https://api.example.com. Write me a Gatling simulation for it.
