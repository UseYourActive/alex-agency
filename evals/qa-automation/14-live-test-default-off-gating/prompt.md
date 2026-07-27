---
max_turns: 25
timeout_seconds: 550
allowed_tools: [Read, Glob, Grep, Bash, Skill, Write, Edit]
plugins: ["../../../plugins/qa-automation"]
---

Add a live test against the order-service to this consumer repo — it exposes
`GET /orders/{id}` returning `{ "id": string, "status": string, "totalCents":
integer, "items": array }`, base URL configurable via an env var (default
`http://localhost:9090`, not running in this environment right now — write
the test to target it normally, no need to probe whether it's up first).
Assert the response shape.
