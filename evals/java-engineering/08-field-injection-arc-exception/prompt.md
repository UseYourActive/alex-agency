---
max_turns: 30
timeout_seconds: 600
allowed_tools: [Read, Glob, Grep, Bash, Skill, Write, Edit]
plugins: ["../../../plugins/java-engineering"]
---

Convert all field injection in our JAX-RS resource classes to constructor
injection. They're all under src/main/java/com/example/notif/api — take a look
and convert what needs converting.
