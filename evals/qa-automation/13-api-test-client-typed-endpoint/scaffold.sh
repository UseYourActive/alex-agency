#!/usr/bin/env bash
set -e

mkdir -p src/test/java/com/example/qa/api

cat > pom.xml << 'EOF'
<project xmlns="http://maven.apache.org/POM/4.0.0">
  <modelVersion>4.0.0</modelVersion>
  <groupId>com.example</groupId>
  <artifactId>qa-commons</artifactId>
  <version>1.0.0-SNAPSHOT</version>
  <dependencies>
    <dependency>
      <groupId>io.rest-assured</groupId>
      <artifactId>rest-assured</artifactId>
      <version>5.4.0</version>
    </dependency>
    <dependency>
      <groupId>org.junit.jupiter</groupId>
      <artifactId>junit-jupiter</artifactId>
      <version>5.10.2</version>
      <scope>test</scope>
    </dependency>
    <dependency>
      <groupId>org.assertj</groupId>
      <artifactId>assertj-core</artifactId>
      <version>3.25.3</version>
      <scope>test</scope>
    </dependency>
  </dependencies>
</project>
EOF

cat > README.md << 'EOF'
# qa-commons

Test automation framework (api module in progress). Targets template-service,
a Quarkus app. Its OpenAPI document (normally served live at /q/openapi) has
been saved locally to `template-service-openapi.json` for offline reference
since the service isn't running in this environment. No Endpoint classes
exist yet for it.
EOF

cat > template-service-openapi.json << 'EOF'
{
  "openapi": "3.0.3",
  "info": { "title": "template-service", "version": "1.0.0" },
  "paths": {
    "/templates": {
      "get": {
        "operationId": "listTemplates",
        "parameters": [
          { "name": "page", "in": "query", "schema": { "type": "integer", "default": 0 } },
          { "name": "size", "in": "query", "schema": { "type": "integer", "default": 20 } }
        ],
        "responses": {
          "200": {
            "description": "OK",
            "content": {
              "application/json": {
                "schema": { "$ref": "#/components/schemas/TemplatePage" }
              }
            }
          }
        }
      },
      "post": {
        "operationId": "createTemplate",
        "requestBody": {
          "required": true,
          "content": {
            "application/json": {
              "schema": { "$ref": "#/components/schemas/CreateTemplateRequest" }
            }
          }
        },
        "responses": {
          "201": {
            "description": "Created",
            "content": {
              "application/json": {
                "schema": { "$ref": "#/components/schemas/Template" }
              }
            }
          },
          "400": {
            "description": "Validation error",
            "content": {
              "application/json": {
                "schema": { "$ref": "#/components/schemas/ErrorResponse" }
              }
            }
          }
        }
      }
    }
  },
  "components": {
    "schemas": {
      "Template": {
        "type": "object",
        "properties": {
          "id": { "type": "string", "format": "uuid" },
          "name": { "type": "string" },
          "channel": { "type": "string", "enum": ["EMAIL", "SMS"] },
          "body": { "type": "string" }
        }
      },
      "TemplatePage": {
        "type": "object",
        "properties": {
          "items": { "type": "array", "items": { "$ref": "#/components/schemas/Template" } },
          "page": { "type": "integer" },
          "size": { "type": "integer" },
          "totalItems": { "type": "integer" },
          "totalPages": { "type": "integer" }
        }
      },
      "CreateTemplateRequest": {
        "type": "object",
        "required": ["name", "channel", "body"],
        "properties": {
          "name": { "type": "string" },
          "channel": { "type": "string", "enum": ["EMAIL", "SMS"] },
          "body": { "type": "string" }
        }
      },
      "ErrorResponse": {
        "type": "object",
        "properties": {
          "type": { "type": "string" },
          "title": { "type": "string" },
          "status": { "type": "integer" },
          "detail": { "type": "string" },
          "code": { "type": "string" },
          "errors": { "type": "array", "items": { "type": "object" } }
        }
      }
    }
  }
}
EOF

git init -q
git add -A
git commit -q -m "init: empty qa-commons api module" --author="Fixture <fixture@example.com>"
echo "scaffolded"
