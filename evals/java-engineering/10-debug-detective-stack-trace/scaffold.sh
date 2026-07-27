#!/usr/bin/env bash
set -e

mkdir -p src/main/java/com/example/notif/domain

git init -q

cat > pom.xml << 'EOF'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.example</groupId>
  <artifactId>notif-service</artifactId>
  <version>1.0.0-SNAPSHOT</version>
</project>
EOF

cat > src/main/java/com/example/notif/domain/DedupService.java << 'EOF'
package com.example.notif.domain;

import jakarta.enterprise.context.ApplicationScoped;
import java.util.HashMap;
import java.util.Map;

@ApplicationScoped
public class DedupService {

    private final Map<String, DedupEntry> seen = new HashMap<>();

    public boolean isDuplicate(String eventId) {
        DedupEntry entry = seen.get(eventId);
        // BUG: seen.get() returns null for a first-time eventId, but this
        // unconditionally calls isExpired() on it below with no null check.
        return !entry.isExpired();
    }

    public void record(String eventId, long timestampMs) {
        seen.put(eventId, new DedupEntry(timestampMs));
    }

    private static final class DedupEntry {
        private final long timestampMs;

        DedupEntry(long timestampMs) {
            this.timestampMs = timestampMs;
        }

        boolean isExpired() {
            return System.currentTimeMillis() - timestampMs > 3_600_000;
        }
    }
}
EOF

git add -A
git commit -q -m "feat(dedup): add DedupService with time-based entry expiry" --author="Fixture <fixture@example.com>"

echo "scaffolded"
