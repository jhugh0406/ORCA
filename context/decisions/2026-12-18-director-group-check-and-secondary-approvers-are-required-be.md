# ADR-026 — Director-group check and secondary approvers are required before Cancel approval

**Date:** 2026-12-18 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Review of the Cancel approval flow raised a finding that the Director group has only one member and that approval authority needed tightening; the reviewer proposed these as code changes.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Apply the Director-group check and add secondary approvers** | Closes the single-member gap and keeps approval authority controlled | Requires a Build session and flow changes |
| **B — Leave the approval check as it is** | No change needed now | Leaves the single-member gap open |

## Decision

Apply the Director-group check to Apply Cancel Request and add secondary approvers, in a Build session.

## Why

Joseph Hughes asked for both changes when answering the review findings.

## Consequences

**Accepted costs:**
- Flow changes must be built and tested before deploy

**What this forecloses:**
- Approval by a single unnamed Director with no backup

**Revisit if:**
Secondary approver model proves unworkable in production

---

_Recorded automatically by Orchestrate when turn 2 finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"74e9b53f-dabf-4627-ab03-d80813963e9f","turn":2,"from":"conversation"} -->
