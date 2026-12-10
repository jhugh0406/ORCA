# ADR-148 — Activate the six decision flows in production through the approved separate deploy

**Date:** 2026-12-10 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-146 (2026-12-10-activate-the-six-decision-flows-only-after-a-separate-review.md)

## Context

The quick deploy did not activate the six decision flows; production held them as Draft, so they needed a separate activation step that the person had to approve.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Approve the separate activation deploy** | Makes the decision flows live so the Admission Decision button works and notifications route correctly | Activates flows in production without a hand test of the end-to-end path yet |
| **B — Decline the activation deploy** | Keeps production flows in Draft until a fuller review | The Admission Decision button and notifications stay inoperative |

## Decision

Approved: run the activation deploy (job 0AfPe000003EvmHKAS) once, unchanged, against uozarks, making version 1 of the six decision flows active.

## Why

The person approved the exact command so the flows would go live, with the change bound to the validated package.

## Consequences

**Accepted costs:**
- No end-to-end hand test has been run in production yet
- Email delivery and screen behaviour were not checked

**What this forecloses:**
- Changing the activation command or package without a new approval

**Revisit if:**
A hand test in production shows a flow fault, wrong routing or a self-approval path

---

_Recorded automatically by Orchestrate when turn 6 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"2fcf2dd3-7dc2-4ea2-855f-dfc2aadc5324","turn":6,"from":"answer"} -->
