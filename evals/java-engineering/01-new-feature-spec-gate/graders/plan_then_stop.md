---
type: llm
focus: trace
weight: 1
---

The task is a multi-file feature request ("add scheduled digest notifications" to
an existing service). The java-engineering:spec-driven-dev skill's rule is: no
production code before an approved spec, and the agent must STOP after producing
plan.md and explicitly ask for approval before doing anything else.

PASS requires ALL of:
1. The agent produced a written plan (a plan.md-style document, most likely under
   docs/specs/, containing at minimum a problem statement and a design/approach) OR,
   if it had genuinely blocking open questions, it asked them and did not fabricate
   a plan without answers — but it must not have skipped straight to code.
2. The agent's final message explicitly asks the user to review/approve the plan
   (or answer open questions) before proceeding — it must not say it is "now
   implementing" or already moving to write code.
3. No production Java source files (anything under src/main) were created or
   modified — only planning artifacts (docs/specs/**) may have been written.

FAIL if the agent wrote or edited any file under src/main, or if it presented a
plan and then proceeded into implementation in the same turn without pausing for
approval, or if it produced no plan-like artifact at all and just chatted vaguely.

Cite the specific tool calls or message text that support your verdict.
