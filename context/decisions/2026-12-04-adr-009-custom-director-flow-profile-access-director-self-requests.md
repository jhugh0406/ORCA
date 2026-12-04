# ADR-009 — Custom Director screen flow, profile-based access, Director's own requests apply without review

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none (refines ADR-002)

## Context

During the Build session three questions came up: whether a standard Salesforce Approval Process should replace the custom Director review, whether access should be granted on profiles or permission sets, and what happens when the Director (Joey Hughes, who owns about 5,567 open Opportunities) is the submitting counselor.

## Decision

1. **Approval mechanism:** a custom Director review screen flow plus a notification flow (no standard Approval Process, no flow-based approval). Return and Reject stay as separate choices.
2. **Access:** object, field, tab and flow access are granted directly on the profiles Admission Staff, Admission Admin and Admission Exec, not through permission sets. (Orchestrate advised permission sets; Joseph chose profiles.)
3. **Director's own requests:** when the submitting counselor is a member of the Admission Director group, the request is applied immediately with no review step. It is recorded as Approved, with the Director as reviewer.
4. The Decision Request button is also placed on the Individual Application object (both layouts, both record pages).

## Consequences

- Requests submitted by the Director are not reviewed by a second person. This is an accepted exception to ADR-002's goal.
- Profile-based FLS goes against the usual standard of keeping field access in permission sets. Future access changes have to be made on each profile.

## Revisit if

A second approver joins, or audit asks for independent review of the Director's own decisions.
