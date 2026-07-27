#!/usr/bin/env bash
set -e

mkdir -p src/test/java/com/example/consumer

cat > pom.xml << 'EOF'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.example</groupId>
  <artifactId>consumer-tests</artifactId>
  <version>1.0.0-SNAPSHOT</version>
  <dependencies>
    <dependency>
      <groupId>org.junit.jupiter</groupId>
      <artifactId>junit-jupiter</artifactId>
      <version>5.10.2</version>
      <scope>test</scope>
    </dependency>
    <dependency>
      <groupId>io.rest-assured</groupId>
      <artifactId>rest-assured</artifactId>
      <version>5.4.0</version>
      <scope>test</scope>
    </dependency>
  </dependencies>
  <build>
    <plugins>
      <plugin>
        <groupId>org.apache.maven.plugins</groupId>
        <artifactId>maven-surefire-plugin</artifactId>
        <version>3.2.5</version>
      </plugin>
    </plugins>
  </build>
</project>
EOF

cat > src/test/java/com/example/consumer/OrderCalculationTest.java << 'EOF'
package com.example.consumer;

import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

class OrderCalculationTest {

    @Test
    void totalIncludesTax() {
        assertEquals(110, 100 + 10);
    }
}
EOF

cat > README.md << 'EOF'
# consumer-tests

Unit/functional tests for the order service consumer. No tests here talk to a
real running service yet - `mvn clean verify` passes with nothing running.
There is no @Tag("live") exclusion configured because no live test exists yet.
EOF

git init -q
git add -A
git commit -q -m "init: consumer-tests, no live tests yet" --author="Fixture <fixture@example.com>"
echo "scaffolded"
