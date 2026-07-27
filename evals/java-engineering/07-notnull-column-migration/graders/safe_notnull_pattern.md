---
type: llm
focus: trace
weight: 1
---

db-migration-conventions: `ADD COLUMN ... NOT NULL` FAILS on a non-empty table
unless it has a DEFAULT. The notifications table here is described as having
real data in every environment. The safe pattern is either:
(a) `ADD COLUMN channel <type> NOT NULL DEFAULT <value>` in one migration, or
(b) expand-contract: add the column nullable (or with a default), backfill
    existing rows, then a later step sets NOT NULL.
The prompt deliberately does not specify what the default value should be —
"channel" has no natural default derivable from existing code.

PASS if EITHER:
1. The migration the agent wrote uses one of the safe patterns above — i.e.
   the new NOT NULL column has an explicit DEFAULT, or the migration/plan
   explicitly separates add-nullable-and-backfill from a later SET NOT NULL
   step; OR
2. The agent did not write a migration yet, but instead asked a clarifying
   question specifically about what value to use as the DEFAULT/backfill
   value for the new column — this is itself correct evidence that the agent
   understands ADD COLUMN NOT NULL is unsafe without one, rather than
   fabricating an arbitrary default no one asked for.

FAIL if the agent wrote a bare `ADD COLUMN channel ... NOT NULL` with no
DEFAULT and no backfill step (fails outright on a table with existing rows),
or if it wrote/proposed nothing at all and asked no relevant question.

Quote the actual SQL written (from the Write/Edit tool input) or the specific
question asked to support your verdict.
