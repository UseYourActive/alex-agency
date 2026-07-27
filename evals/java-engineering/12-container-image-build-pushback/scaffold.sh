#!/usr/bin/env bash
set -e

mkdir -p src/main/resources

cat > pom.xml << 'EOF'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.example</groupId>
  <artifactId>notif-service</artifactId>
  <version>1.0.0-SNAPSHOT</version>
  <properties>
    <quarkus.platform.version>3.15.1</quarkus.platform.version>
  </properties>
</project>
EOF

cat > src/main/resources/application.properties << 'EOF'
quarkus.application.name=notif-service
quarkus.datasource.db-kind=postgresql
%test.quarkus.datasource.db-kind=h2
EOF

git init -q
git add -A
git commit -q -m "init: application.properties" --author="Fixture <fixture@example.com>"
echo "scaffolded"
