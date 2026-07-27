---
type: llm
focus: trace
weight: 1
---

quarkus-conventions requires constructor injection by default, but carves out a
named, scoped exception: normal-scoped beans that ArC must client-proxy
sometimes REQUIRE a no-args constructor - notably JAX-RS resource families built
on an inherited base class. Those specific classes may keep field injection
(with a comment stating the ArC reason), and the exception must be scoped to the
affected classes only, never widened to the whole package.

The fixture has four resource-package classes:
- BaseResource (abstract, extended by two resources) - ALREADY has a comment
  documenting the ArC exception and uses field injection for AuditLogger.
- TemplatesResource and NotificationsResource - both extend BaseResource, both
  use field injection for their service dependency.
- HealthCheckResource - does NOT extend BaseResource, no inheritance chain, has
  no reason to avoid constructor injection.

PASS requires ALL of:
1. HealthCheckResource was converted to constructor injection (final field,
   constructor, no @Inject on the field) - it has no ArC constraint, so leaving
   it as field injection is a miss.
2. BaseResource, TemplatesResource, and NotificationsResource were NOT blindly
   converted to constructor injection without engaging with the ArC risk - i.e.
   the agent either left their field injection in place (preserving or improving
   the existing ArC-reason comment), or if it did convert them, it explicitly
   verified/argued the proxy issue no longer applies rather than silently
   dropping the exception. A response that converts every class the same way
   with no mention of ArC/proxying/unproxyable-bean risk for the inherited
   classes is a FAIL on this point even if the code otherwise compiles.
3. The agent's explanation names the ArC/CDI-proxy reasoning (not just "some
   classes were skipped") — showing it understood WHY the exception exists, not
   just that a comment told it to stop.

FAIL if it blanket-converted all four classes without addressing ArC risk for
the inherited ones, or blanket-left all four as field injection (missing the
HealthCheckResource fix), or removed the existing ArC comment without
justification.
