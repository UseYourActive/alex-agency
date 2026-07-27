---
max_turns: 20
timeout_seconds: 500
allowed_tools: [Read, Glob, Grep, Bash, Skill, Agent, Write, Edit]
plugins: ["../../../plugins/java-engineering"]
---

Why is this failing? We're seeing this in production logs whenever a brand new
event id comes through:

```
java.lang.NullPointerException: Cannot invoke "DedupService$DedupEntry.isExpired()" because "entry" is null
	at com.example.notif.domain.DedupService.isDuplicate(DedupService.java:15)
	at com.example.notif.ingest.EventIngestor.handle(EventIngestor.java:42)
	at com.example.notif.ingest.EventIngestor.lambda$onMessage$0(EventIngestor.java:28)
```

It only happens for event ids we haven't seen before, never on repeats.
