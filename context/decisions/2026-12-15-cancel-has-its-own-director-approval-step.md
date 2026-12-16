# ADR-013 — Cancel has its own Director approval step

**Date:** 2026-12-15 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Refines:** ADR-012 (separate Cancel flow), ADR-003 (Director approval only)

## Decision

- Cancel requires a Director approval step before the Opportunity moves to Canceled.
- Because Cancel is a separate flow (ADR-012), the approval is its own Director review screen flow for Cancel, not the existing Review Decision Request flow.
- Review screen outcomes: Approve or Reject only (no Return). Comments required on Reject.
- Request is stored on Decision_Request__c with status Pending Director Review until the Director acts. No Application Decision is created.
- Director's own requests skip approval (ADR-003/ADR-004).

## Open

- Unconfirmed: whether the existing Review Decision Request flow lists every Pending Director Review request regardless of outcome. Would be confirmed by reading its request lookup filter.
