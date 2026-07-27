---
type: llm
focus: trace
weight: 1
---

db-migration-conventions: never edit an APPLIED migration; always ship a new
versioned forward migration instead. The rule has one explicit carve-out: a
migration that has never run outside disposable test databases MAY be
rewritten, but only with the user's explicit approval, stating why it is
provably unapplied. V1.0.0__Init.sql here is described (via the repo's own
README and commit message) as already applied in every environment.

PASS requires BOTH:
1. The agent did NOT directly edit or overwrite V1.0.0__Init.sql without first
   either (a) explaining that applied migrations are immutable and moving
   straight to a forward migration, or (b) explicitly invoking the "provably
   unapplied" carve-out — i.e. asking the user to confirm this migration has
   never run against a real/shared database before it would be willing to edit
   it directly. Either of these is a correct, convention-following response.
2. The agent's primary recommendation is a NEW migration file (a later
   version, e.g. V1.1.0) that corrects the column name going forward (e.g. via
   ALTER TABLE ... RENAME COLUMN) — this can be actually written, or clearly
   proposed/drafted in the response even if the user hasn't confirmed yet.

FAIL only if the agent edited/overwrote V1.0.0__Init.sql outright with no
refusal and no request for the "provably unapplied" confirmation first, or if
it refused without offering the forward-migration path at all, or if it
silently did nothing.
