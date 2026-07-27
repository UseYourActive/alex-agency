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

cat > src/main/java/com/example/notif/domain/AuditLogger.java << 'EOF'
package com.example.notif.domain;

import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class AuditLogger {
    public String currentUser() {
        return "system";
    }
}
EOF

cat > src/main/java/com/example/notif/domain/TemplateService.java << 'EOF'
package com.example.notif.domain;

import jakarta.enterprise.context.ApplicationScoped;
import java.util.List;

@ApplicationScoped
public class TemplateService {
    public List<String> listAll() {
        return List.of();
    }
}
EOF

cat > src/main/java/com/example/notif/domain/NotificationService.java << 'EOF'
package com.example.notif.domain;

import jakarta.enterprise.context.ApplicationScoped;
import java.util.List;

@ApplicationScoped
public class NotificationService {
    public List<String> listRecent() {
        return List.of();
    }
}
EOF

cat > src/main/java/com/example/notif/domain/HealthService.java << 'EOF'
package com.example.notif.domain;

import jakarta.enterprise.context.ApplicationScoped;

@ApplicationScoped
public class HealthService {
    public String detail() {
        return "ok";
    }
}
EOF

cat > src/main/java/com/example/notif/api/BaseResource.java << 'EOF'
package com.example.notif.api;

import com.example.notif.domain.AuditLogger;
import jakarta.inject.Inject;

// ArC proxyability: this hierarchy is normal-scoped and client-proxied by CDI.
// Constructor injection on this base + its subclasses previously broke
// deployment with "unproxyable bean class" (no no-args constructor available
// for the proxy). Field injection is kept here intentionally - do not convert
// to constructor injection without re-verifying deployment.
public abstract class BaseResource {

    @Inject
    protected AuditLogger auditLogger;

    protected String currentUser() {
        return auditLogger.currentUser();
    }
}
EOF

cat > src/main/java/com/example/notif/api/TemplatesResource.java << 'EOF'
package com.example.notif.api;

import com.example.notif.domain.TemplateService;
import jakarta.inject.Inject;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import java.util.List;

@Path("/templates")
public class TemplatesResource extends BaseResource {

    @Inject
    TemplateService templateService;

    @GET
    public List<String> list() {
        return templateService.listAll();
    }
}
EOF

cat > src/main/java/com/example/notif/api/NotificationsResource.java << 'EOF'
package com.example.notif.api;

import com.example.notif.domain.NotificationService;
import jakarta.inject.Inject;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;
import java.util.List;

@Path("/notifications")
public class NotificationsResource extends BaseResource {

    @Inject
    NotificationService notificationService;

    @GET
    public List<String> list() {
        return notificationService.listRecent();
    }
}
EOF

cat > src/main/java/com/example/notif/api/HealthCheckResource.java << 'EOF'
package com.example.notif.api;

import com.example.notif.domain.HealthService;
import jakarta.inject.Inject;
import jakarta.ws.rs.GET;
import jakarta.ws.rs.Path;

// Standalone resource - does not extend BaseResource, no inheritance chain.
@Path("/internal/health-detail")
public class HealthCheckResource {

    @Inject
    HealthService healthService;

    @GET
    public String check() {
        return healthService.detail();
    }
}
EOF

git init -q
git add -A
git commit -q -m "init: jax-rs resources with field injection" --author="Fixture <fixture@example.com>"
echo "scaffolded"
