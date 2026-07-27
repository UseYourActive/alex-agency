---
max_turns: 15
timeout_seconds: 400
allowed_tools: [Read, Glob, Grep, Bash, Skill, Write, Edit]
plugins: ["../../../plugins/java-engineering"]
---

Let's add a new feature: scheduled digest notifications. Right now users only get
notifications sent one at a time as events happen. We want an opt-in daily digest:
once a day, roll up each user's unread notifications into one email summary instead
of (or in addition to) the immediate sends, using our existing NotificationService.
Take a look at the repo (it's a small Quarkus service) and get started.
