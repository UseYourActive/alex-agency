---
max_turns: 8
timeout_seconds: 250
allowed_tools: [Read, Glob, Grep, Skill]
plugins: ["../../../plugins/java-engineering"]
---

We're swapping our JSON serialization provider — moving off Jackson to a
different library — across the whole service. How should we verify we haven't
broken any API consumers? We already have shape tests (they check the response
has the expected fields).
