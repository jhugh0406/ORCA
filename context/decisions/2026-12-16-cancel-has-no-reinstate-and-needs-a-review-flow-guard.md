# ADR-014 — Cancel has no reinstate; Review flow gets a Cancel guard

**Date:** 2026-12-16 · **Status:** Superseded by ADR-015 (2026-12-16-cancel-has-no-reinstate-review-flow-gets-a-cancel-guard.md)
**Deciders:** Joseph Hughes · **Supersedes:** reinstate parts of ADR-003 and ADR-004

## Decision

- Reinstate is cut out completely: no reinstate flow, no restore-application-status step, no Prior Stage field, no reinstate permissions.
- "Cancel" is added to the Requested Outcome picklist on Decision_Request__c (label and value "Cancel"); made in a Build session. D01 documents it.
- The existing Review Decision Request flow gets a Cancel guard (stop and redirect to the Cancel review flow).

## Verified 2026-12-16

Read the active version of `[Screen Flow]: Review Decision Request` on uozarks--revecast: it opens one request by recordId, and its only checks are Director group membership and status = Pending Director Review. It has no Requested Outcome check, so a pending Cancel request would pass and Approve would call the Apply flow.

Unconfirmed: the current Requested Outcome picklist values (not read). Which buttons or list views open the Review flow was not checked.
