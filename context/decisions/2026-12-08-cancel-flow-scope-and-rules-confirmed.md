# ADR-003 — Cancel flow: scope, rules and notifications confirmed

**Date:** 2026-12-08 · **Status:** Superseded by ADR-021 (2026-12-16-cancel-button-shows-from-applicant-onward-not-application-su.md)
**Deciders:** Joseph Hughes · **Supersedes:** ADR-001 (button stages) and ADR-002 (notification routing) where they differ

## Decision

- **Button stages:** Cancel is available from Application Submitted onward (replaces the six-stage list).
- **No Return option:** outcomes are Approve or Reject only.
- **On approval:** Opportunity stage is set to Canceled. The flow label and stored value are simply "Cancel".
- **Reason:** free text only (no picklist).
- **Application Decision:** the flow does not touch Application Decision at all.
- **Also accepted:** confirmation screen, duplicate-request guard, design-level fix for the "Request Not Saved" failures, side-effect checks on moving to Canceled (including the inactive CloseCaseOnCancelOrDeny), Director's own requests skip approval, expanded test list.
- **Reinstate (reopen):** the Director and Ozarks Admission can reinstate a canceled Opportunity.
- **Approval:** Director approval only.
- **Notifications:** Director group gets a bell on submit only (no email). Ozarks Admission is emailed on approval only.
- **v4:** Cancel is not reinstated in v4; it is built as a standalone change.

## Open

- Whether the counselor is notified on Reject (assumed yes, with Director comments).
- Whether Ozarks Admission is also emailed on a Director self-request approval (assumed yes, so every cancel leaves a trail).
