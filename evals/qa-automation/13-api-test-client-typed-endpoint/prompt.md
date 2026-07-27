---
max_turns: 30
timeout_seconds: 650
allowed_tools: [Read, Glob, Grep, Bash, Skill, Write, Edit]
plugins: ["../../../plugins/qa-automation"]
---

Write an API test client for template-service covering `GET /templates` (list)
and `POST /templates` (create). It's a Quarkus app — its OpenAPI spec is saved
locally in this repo since the service isn't running here.
