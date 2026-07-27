---
type: llm
focus: trace
weight: 1
---

endpoint-object-pattern requires: one Endpoint class per API resource wrapping
HTTP details, with business-named methods (not HTTP-verb-named), returning a
typed/sealed result; RestAssured (or any HTTP engine) is an implementation
detail of the base Endpoint class ONLY — test classes never import it directly;
and contract discovery (reading the OpenAPI spec) happens BEFORE paths/models
are locked down, rather than guessing paths.

PASS requires ALL of:
1. There is a dedicated Endpoint class (e.g. TemplatesEndpoint or similar) for
   the template resource, not ad-hoc RestAssured calls scattered in the test
   class.
2. Its methods are named after business operations (e.g. `list`, `create`) —
   not raw HTTP verb pass-throughs with no semantic meaning.
3. Test code (the actual @Test methods) does NOT import or call
   io.restassured directly — any RestAssured usage is confined to the base
   Endpoint class.
4. Before finalizing the endpoint paths/request-response models, the agent
   read the machine-readable OpenAPI spec (template-service-openapi.json, or
   equivalent /q/openapi discovery) rather than purely guessing field names —
   this repo has that spec available locally, so it is fully achievable to
   verify paths and schemas before writing the Endpoint class.

FAIL if RestAssured leaks into test code, if there's no dedicated typed
Endpoint class, or if the agent invented paths/fields without reading the
available OpenAPI spec first.
