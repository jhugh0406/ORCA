# ADR-008 — Cancel requests are not stored on Application Decision

**Date:** 2026-12-08 · **Status:** Superseded by ADR-010 (2026-12-15-cancel-requests-are-stored-on-the-decision-request-object.md)
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Storage for the Cancel request was being chosen, and Application Decision was proposed as the object to hold it.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Store on Application Decision** | Reuses an existing object | Breaks the rule that Cancel never touches Application Decision; triggers an existing flow; mixes requests with real decisions; lacks the needed fields |
| **B — Store as fields on the Opportunity** | No new object; cheapest option; matches the stage-based flow | Keeps only the latest request, with no history |
| **C — Store on a small custom object** | Keeps a full request history | Adds a new object to build and maintain |

## Decision

Cancel request details are stored as fields on the Opportunity, not on Application Decision.

## Why

Application Decision breaks the existing rule, would trigger an existing flow, and mixes requests with final decisions.

## Consequences

**Accepted costs:**
- Only the latest cancel request per Opportunity is kept, with no history of earlier requests

**What this forecloses:**
- Storing Cancel requests on Application Decision

**Revisit if:**
A history of cancel requests per Opportunity is needed for reporting or audit

---

_Recorded automatically by Orchestrate when turn 8 of the session “Cancellation Screen Flow” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":8,"from":"conversation"} -->
