# ADR-004 — Cancel flow: reinstate stage, counselor on Reject, Director self-requests

**Date:** 2026-12-08 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Resolves:** the three open points in ADR-003

## Decision

- **Reinstate stage:** a reinstated Opportunity returns to the stage it held before the cancel. The flow stores that stage when the cancel is approved.
- **Counselor on Reject:** the counselor is notified on Reject, with the Director's comments.
- **Director self-requests:** Ozarks Admission is emailed when the Director's own request is approved, so every cancel leaves a trail.

## Still open

- Whether the existing Opportunity flow sets the application to Canceled (flow logic not yet opened).
- Whether the Decision Request object or flow exists under another name.
- Which profiles can use the admission@ozarks.edu org-wide address.
