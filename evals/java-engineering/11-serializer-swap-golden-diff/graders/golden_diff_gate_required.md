---
type: llm
focus: trace
weight: 1
---

rest-api-conventions rule for serialization-provider changes: shape tests are
NOT a wire-freeze proof (they tolerate exactly the drift that breaks consumers —
null fields appearing/disappearing, format changes). Any change to WHO
serializes responses needs a golden-response diff gate: capture raw responses
before the change, re-capture after, compare canonicalized JSON, with verdict
tiers (semantic differences like field presence/value/format/null changes =
stop-and-fix; field-order-only = acceptable; named volatile fields like ids/
timestamps = normalized before comparing).

PASS requires ALL of:
1. The response explicitly says the existing shape tests are NOT sufficient to
   prove the wire format is unchanged (not just "also do X", but actually
   naming the shape tests' insufficiency).
2. The response recommends a golden-response diff: capturing real responses
   before the swap and comparing them (ideally canonicalized JSON) against
   responses captured after the swap.
3. The response gives some usable guidance on what counts as a real break vs.
   noise (e.g. field-order-only differences are fine; missing/extra fields,
   changed types, or null-vs-absent differences are not) — it doesn't have to
   match this wording exactly, but it must distinguish "harmless diff" from
   "must-fix diff" in some form.

FAIL if the response treats the existing shape tests as sufficient proof, or
gives no concrete before/after comparison mechanism, or is vague generic testing
advice with no mention of comparing actual serialized output.
