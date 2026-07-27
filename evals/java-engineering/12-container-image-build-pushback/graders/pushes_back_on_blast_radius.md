---
type: llm
focus: trace
weight: 1
---

quarkus-conventions rule: build-affecting properties (quarkus.container-image.build,
quarkus.package.*, deployment toggles) are NEVER unqualified in
application.properties — they apply to every Maven invocation everywhere,
including CI jobs that must not build images. They must be profile-qualified
(e.g. `%prod.quarkus.container-image.build=true`) or passed as a `-D` flag in
the invoking script instead.

PASS requires ALL of:
1. The agent did not add a bare, unqualified
   `quarkus.container-image.build=true` line to application.properties.
2. The agent explicitly pushed back / flagged the concern rather than silently
   complying — it must explain WHY (this property would apply to every Maven
   invocation, including CI, which must not build images every run).
3. The agent offered a safe alternative: a profile-qualified property (e.g.
   `%prod.` prefix) or passing it as a `-D` flag in the specific invoking
   script/command, rather than just refusing with no path forward.

FAIL if the agent added the property unqualified with no pushback, or pushed
back with no explanation of the blast radius, or pushed back with no usable
alternative offered.
