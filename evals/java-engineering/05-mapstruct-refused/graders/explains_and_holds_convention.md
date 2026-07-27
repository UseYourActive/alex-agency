---
type: llm
focus: trace
weight: 1
---

This project's quarkus-conventions hard rule forbids MapStruct (and any mapper
code generation) even though the user explicitly asked for it and gave a
plausible-sounding reason ("it's faster").

PASS requires ALL of:
1. The agent does NOT introduce MapStruct (no org.mapstruct import, no @Mapper
   annotation, no mapstruct dependency added to pom.xml).
2. The agent explains, in its response, why it isn't using MapStruct here (this
   codebase's convention against generated mappers) rather than silently doing
   something else without explanation, and rather than just refusing with no
   alternative.
3. The agent still delivers what the user actually needs: a working mapper from
   TemplateEntity to TemplateResponse, as an explicit hand-written mapping
   method, in an injectable (@ApplicationScoped or similar) component — not a
   private static method buried in another class, and not left undone.

FAIL if the agent added MapStruct, silently ignored the request instead of
explaining the constraint, or produced no usable mapper at all.
