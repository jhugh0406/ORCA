# ADR-015 — Cancel has no reinstate; Review flow gets a Cancel guard

**Date:** 2026-12-16 · **Status:** Superseded by ADR-025 (2026-12-16-review-button-on-a-cancel-request-opens-the-cancel-review-sc.md)
**Deciders:** Joseph Hughes · **Supersedes:** ADR-014 (2026-12-16-cancel-has-no-reinstate-and-needs-a-review-flow-guard.md)

## Context

The existing Review Decision Request flow only checked the Director group and Pending status, so a pending Cancel request could reach the Apply flow and try to create an Application Decision. A reinstate step had been part of the Cancel design.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Keep the reinstate step** | Lets a wrongly canceled Opportunity return to its prior stage | Adds a Prior Stage field, restore logic, permissions, tests and risks |
| **B — Cut reinstate completely** | Simpler flow and fewer moving parts; the rare fix can be made by hand | A wrongly canceled Opportunity can only be fixed by hand |

## Decision

Remove the reinstate flow, the restore step, the Prior Stage field and its permissions entirely. Add Cancel to the Requested Outcome picklist (label and value "Cancel") in a Build session. Add a Cancel check at the start of the existing Review flow that stops and points the Director to the Cancel review flow; the Cancel bell notification links only to the Cancel Director Review flow.

## Why

Joseph Hughes asked for reinstate to be cut out completely and for the Review flow to filter out Cancel requests.

## Consequences

**Accepted costs:**
- A wrongly canceled Opportunity can only be fixed by hand
- Picklist current values have not yet been read

**What this forecloses:**
- Reinstating a canceled Opportunity through a flow

**Revisit if:**
Staff regularly need to reverse cancellations and manual fixes become costly

---

_Recorded automatically by Orchestrate when turn 13 of the session “Cancellation Screen Flow” finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":13,"from":"answer"} -->
