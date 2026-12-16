# ADR-010 — Cancel requests are stored on the Decision Request object

**Date:** 2026-12-15 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-008 (2026-12-08-cancel-requests-are-not-stored-on-application-decision.md)

## Context

Earlier comparison wrongly concluded Decision Request did not exist; a live query later found Decision_Request__c with 23 fields and 23 records, so the choice of storage home was reopened.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Decision Request object (Decision_Request__c)** | Already has a lookup to the Opportunity, request detail fields, and keeps full request history; fixes the latest-request-only weakness of Opportunity fields. | Requires adding a Cancel value to Requested Outcome and a field for the prior stage; existing flows reading this object need checking. |
| **B — Opportunity fields** | Simple, one record per Opportunity. | Only the latest request is kept; history is lost. |

## Decision

Cancel requests will be stored as Decision Request records on the Decision Request object, not as new Opportunity fields.

## Why

The object already links to the Opportunity, holds request details, and keeps every request as history, which Opportunity fields cannot do.

## Consequences

**Accepted costs:**
- Add a Cancel value to Requested Outcome
- Add a field for the stage held before cancel, on Decision Request or Opportunity
- Check existing flows that read Decision Request so Cancel records are not treated as Admit, Hold or Deny

**What this forecloses:**
- Storing cancel request details as new fields on the Opportunity

**Revisit if:**
Decision Request proves unable to hold the cancel data cleanly, or the flows reading it cannot be adapted safely.

---

_Recorded automatically by Orchestrate when turn 9 of the session “Cancellation Screen Flow” finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":9,"from":"answer"} -->
