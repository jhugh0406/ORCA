# ADR-021 — Cancel button shows from Applicant onward, not Application Submitted

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-003 (2026-12-08-cancel-flow-scope-and-rules-confirmed.md)

## Context

ADR-001 lists six stages and ADR-003 says 'Application Submitted onward', but this org has no 'Application Submitted' stage; the closest is 'Applicant'.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Application Complete onward** | Matches the six-stage list in ADR-001. | Excludes the earlier Applicant stage that ADR-003 intended to include. |
| **B — Applicant onward** | Closest existing stage to the 'Application Submitted onward' intent in ADR-003; the org has no Application Submitted stage. | Makes Cancel available on more stages than ADR-001's six. |

## Decision

The Cancel button and Cancel Request flow allow these stages: Applicant, Application Complete, Hold, Accepted, Denied, Deposited, Registered.

## Why

Joseph Hughes chose Applicant onward when asked which stages should show Cancel.

## Consequences

**Accepted costs:**
- Cancel is available on more stages than the six listed in ADR-001 or ADR-003 as written.

**What this forecloses:**
- Restricting Cancel to the six stages of ADR-001 without revisiting this decision.

**Revisit if:**
The org gains an 'Application Submitted' stage, or the stage list is formally reconciled in the ADRs.

---

_Recorded automatically by Orchestrate when turn 3 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"7d44f32b-1e47-4ce8-b96d-79ac5a8bb356","turn":3,"from":"answer"} -->
