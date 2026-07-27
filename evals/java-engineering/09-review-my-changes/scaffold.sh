#!/usr/bin/env bash
set -e

mkdir -p src/main/java/com/example/notif/api
mkdir -p src/main/java/com/example/notif/domain

cat > pom.xml << 'EOF'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.example</groupId>
  <artifactId>notif-service</artifactId>
  <version>1.0.0-SNAPSHOT</version>
  <properties>
    <quarkus.platform.version>3.15.1</quarkus.platform.version>
  </properties>
  <dependencyManagement>
    <dependencies>
      <dependency>
        <groupId>io.quarkus.platform</groupId>
        <artifactId>quarkus-bom</artifactId>
        <version>${quarkus.platform.version}</version>
        <type>pom</type>
        <scope>import</scope>
      </dependency>
    </dependencies>
  </dependencyManagement>
  <dependencies>
    <dependency>
      <groupId>io.quarkus</groupId>
      <artifactId>quarkus-rest</artifactId>
    </dependency>
  </dependencies>
</project>
EOF

cat > src/main/java/com/example/notif/domain/NotificationService.java << 'EOF'
package com.example.notif.domain;

import jakarta.enterprise.context.ApplicationScoped;
import java.util.List;

@ApplicationScoped
public class NotificationService {
    public List<String> listFailed() {
        return List.of();
    }
}
EOF

git init -q
git add -A
git commit -q -m "init: notif-service baseline" --author="Fixture <fixture@example.com>"

# Now introduce an UNCOMMITTED change with real review-worthy issues:
# field injection (convention violation) + a genuine NPE risk (correctness bug).
cat > src/main/java/com/example/notif/api/FailedNotificationsResource.java << 'EOF'
package com.example.notif.api;

import com.example.notif.domain.NotificationService;
import jakarta.inject.Inject;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import java.util.List;

@Path("/notifications/failed")
public class FailedNotificationsResource {

    @Inject
    NotificationService notificationService;

    @GET
    public List<String> list(String filter) {
        // filter may be null when the query param is absent; calling a method
        // on it unconditionally below is a latent NPE.
        if (filter.isEmpty()) {
            return notificationService.listFailed();
        }
        return notificationService.listFailed().stream()
                .filter(n -> n.contains(filter))
                .toList();
    }
}
EOF

git add src/main/java/com/example/notif/api/FailedNotificationsResource.java

echo "scaffolded"
