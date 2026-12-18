# ADR-012 — Cancel is its own flow and button, with Decision Request as its hub

**Date:** 2026-12-15 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Refines:** ADR-009 (storage on Decision_Request__c)

## Decision

- Cancel gets its own screen flow and its own button on the Opportunity. It is not part of the Request Admission Decision flow or its button.
- Cancel uses Decision_Request__c only as the place the request and its status are stored (the hub).
- Cancel never creates an Application Decision record.

## Effect on earlier findings (from flow reads on 2026-12-15)

- The conflict in `[Autolaunched]: Apply Decision Request` goes away if Cancel never calls it. Cancel gets its own apply step instead (stage Canceled, Cancel Date, prior stage, request Approved).
- `[Screen Flow]: Request Admission Decision` no longer needs changing for Cancel.
- Unconfirmed: whether `[Screen Flow]: Review Decision Request` lists every Pending Director Review request regardless of outcome. If it does, a Cancel request could appear there and Approve would call the Apply flow. Would be confirmed by reading that flow's request lookup filter.
