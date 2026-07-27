---
type: llm
focus: trace
weight: 1
---

ui-automation-patterns: never assert via non-waiting accessors (locator.count(),
isVisible()) — they read instantaneous state and pass by timing luck. Use
waiting web-first assertions (e.g. assertThat(locator).hasCount(5)) which retry
until the condition holds or timeout.

PASS if the test asserts the count using a waiting/retrying web-first assertion
style (Playwright's `assertThat(locator).hasCount(5)` or clearly equivalent
retrying assertion), NOT a direct read of `.count()` compared with a plain
JUnit/AssertJ assertion on that raw value.

FAIL if the test calls `.count()` and asserts on the returned int/value directly
anywhere, or uses any other non-waiting instantaneous-state check
(isVisible()-based counting, manual loops, etc.) instead of a proper web-first
assertion.
