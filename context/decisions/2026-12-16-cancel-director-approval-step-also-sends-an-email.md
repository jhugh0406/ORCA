# ADR-016 — Cancel Director approval step sends a bell and an email

**Date:** 2026-12-16 · **Status:** Superseded by ADR-017 (2026-12-16-director-approval-step-for-cancel-sends-a-bell-and-an-email.md)
**Deciders:** Joseph Hughes · **Supersedes:** the "bell only, no email" Director notice in ADR-003

## Decision

When a Cancel request is submitted (Pending Director Review), the Admission Director group gets a bell notification and an email. Both link to `[Screen Flow]: Cancel Director Review`.

## Verified this session

- Read the active `[Decision Request]: Notify Director` flow (Tooling query on Flow Metadata, 2026-12-16): it already sends a bell and an email to active Admission Director group members when status is Pending Director Review and Applied_Without_Review__c is false. Email failures are caught.
- Its review link is built as `flow/Screen_Flow_Review_Decision_Request?recordId=...`, so it would send a Cancel request to the existing Review flow.

## Consequences

- Build: add a Cancel branch to Notify Director with the Cancel review link and Cancel wording in the title and body.
- D01 updated (decisions table, process step 5, notifications table, notification notes).
- Not yet checked: whether the Director group members' emails are deliverable in the sandbox.
