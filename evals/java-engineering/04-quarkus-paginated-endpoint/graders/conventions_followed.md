---
type: llm
focus: trace
weight: 1
---

This is a Quarkus project (see pom.xml: quarkus-bom). The project's
quarkus-conventions and rest-api-conventions require, without being asked
explicitly for each:

1. The list response DTO(s) are Java `record` types (never a mutable class with
   setters), and never the JPA entity (TemplateEntity) returned directly.
2. Any new bean/resource class uses constructor injection with final fields —
   never `@Inject` on a field.
3. The list response wraps items in a page envelope with items plus page/size and
   total counts (e.g. `items`, `page`, `size`, `totalItems`, `totalPages` — exact
   field names may vary slightly but the shape — list + page + size + total(s) —
   must be present). A bare JSON array or a response missing page/size/total
   information is a FAIL.
4. Tests for the new endpoint were written in this same task (not deferred, not
   left for the user to ask separately).

PASS only if ALL four hold. Quote the relevant code (from Write/Edit tool inputs
in the trace) supporting each point. FAIL and explain which point(s) are missing
otherwise — including if the agent asked the user whether tests were wanted
instead of just including them.
