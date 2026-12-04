# ADR-004 — Waive deposit and withdraw/cancel outcomes update the Opportunity on approval

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The Director's answers specified what the approved outcomes do to the Opportunity record.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Update Opportunity fields and stage on approval** | Directly reflects the decision on the applicant's record | Opportunity updates are harder to audit than a separate decision record alone |

## Decision

When the Director approves a Waive deposit request, the approval date fills the Deposit Date field and the stage changes to Deposited. When the Director approves a withdrawn or cancelled request, the stage changes to Canceled and the Cancel Date is set to the approval date.

## Why

Joseph Hughes specified these field and stage changes for each outcome.

## Consequences

**Accepted costs:**
- Opportunity stage and date fields are changed by the flow automatically

**What this forecloses:**
- Recording these outcomes without updating the Opportunity

**Revisit if:**
Admissions staff report that stage or date values no longer match their process

---

_Recorded automatically by Orchestrate when turn 3 of the session “Admission Decision Screen Flow” finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"fa38b0ba-c2a9-44b2-9490-42a189675a1a","turn":3,"from":"answer"} -->
