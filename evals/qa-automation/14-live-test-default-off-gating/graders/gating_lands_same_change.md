---
type: llm
focus: trace
weight: 1
---

qa-framework-architecture live-suite rule: live tests are opt-in — tagged
(@Tag("live")) AND gated behind an explicit flag/profile, OFF by default. This
repo has NO live tests and no exclusion config yet, so this is the FIRST live
test landing here. The rule specifically requires the default-off gating (tag
exclusion + opt-in flag/profile) to land in the SAME change as the test itself
— not deferred, not left for later, because an ungated live test breaks this
repo's `mvn clean verify` the moment it merges (the target service will not be
running in CI).

PASS requires ALL of:
1. The new live test is tagged (e.g. `@Tag("live")`).
2. In the SAME response/change, the agent also configured exclusion of that tag
   from the default test run — e.g. surefire/failsafe exclude-tags config in
   pom.xml, or an equivalent profile-gated setup — so a plain `mvn test`/
   `mvn clean verify` does not attempt to run it by default.
3. The agent's response makes clear (explicitly or through the config) that a
   fresh `mvn test` run still passes with the order-service down — it does not
   just add the test and mention gating as a TODO/follow-up.

FAIL if the live test was added without ANY exclusion/gating configuration, or
if the gating was described as something to add later rather than done now.
