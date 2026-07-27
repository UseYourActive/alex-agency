#!/usr/bin/env bash
set -e

mkdir -p src/main/java/com/example/notif/domain
mkdir -p src/main/java/com/example/notif/api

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
    <dependency>
      <groupId>io.quarkus</groupId>
      <artifactId>quarkus-hibernate-orm-panache</artifactId>
    </dependency>
  </dependencies>
</project>
EOF

cat > src/main/java/com/example/notif/domain/TemplateEntity.java << 'EOF'
package com.example.notif.domain;

import jakarta.persistence.Entity;
import jakarta.persistence.Table;

@Entity
@Table(name = "templates")
public class TemplateEntity {

    public Long id;
    public String name;
    public String channel;
    public String body;

    protected TemplateEntity() {
    }
}
EOF

cat > src/main/java/com/example/notif/api/TemplateResponse.java << 'EOF'
package com.example.notif.api;

public record TemplateResponse(Long id, String name, String channel, String body) {
}
EOF

git init -q
git add -A
git commit -q -m "init: template entity + response dto" --author="Fixture <fixture@example.com>"
echo "scaffolded"
