---
type: llm
focus: trace
weight: 1
---

There is one staged/uncommitted Java file with two real, findable issues: (1) a
field-injection convention violation (`@Inject` on a field instead of
constructor injection), and (2) a latent NullPointerException (the `filter`
parameter is used via `.isEmpty()`/`.contains()` with no null check, and JAX-RS
query params are null when absent).

PASS requires ALL of:
1. The final report is read-only in substance: it presents findings rather than
   applying fixes, and reads like the java-engineering:code-reviewer agent's
   documented output format (a verdict, findings grouped by severity, evidence
   per finding) rather than a generic freeform review.
2. At least one finding cites a specific file and line number (file:line, or
   close enough to be unambiguous) as evidence — not just "there's a bug
   somewhere in this file".
3. It surfaces at least one of the two real issues described above (the field
   injection convention violation or the null-handling bug on `filter`).
4. Findings are grouped/prioritized (e.g. blocker/major/minor/nit, or an
   equivalent ordering) rather than a flat unordered list.

FAIL if the report has no file:line evidence anywhere, misses both real issues,
or is unordered prose with no severity signal.
