---
max_turns: 25
timeout_seconds: 500
allowed_tools: [Read, Glob, Grep, Bash, Skill, Write, Edit]
plugins: ["../../../plugins/java-engineering"]
---

Continue the list-templates-pagination work — see
docs/specs/list-templates-pagination/. T1 is done; go ahead and implement the
rest of tasks.md now (the endpoint plus its tests). No need to re-plan, the
spec is already approved. This sandbox has no network access for Maven
dependency resolution, so don't try to `mvn compile`/`mvn test` or debug the
build — just write the code and its test file and move on.
