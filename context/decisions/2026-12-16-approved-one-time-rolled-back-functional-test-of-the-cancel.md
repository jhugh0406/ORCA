# ADR-024 — Approved one-time rolled-back functional test of the Cancel change in the sandbox

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Orchestrate needed approval to run Apex it could not read ahead of time in uozarks--revecast to test the Cancel change.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Approve the single command** | Verifies the Cancel logic; the final forced error rolls back every saved record and email. | Runs unreviewed Apex code in the sandbox. |
| **B — Decline** | No Apex run in the org. | Cancel logic cannot be checked before merge. |

## Decision

Run the approved test command exactly once, unchanged, in uozarks--revecast.

## Why

Joseph Hughes approved it, so the Cancel logic could be verified without saving records or sending emails.

## Consequences

**Accepted costs:**
- Test data is created then rolled back within the sandbox.

**What this forecloses:**
- None recorded.

**Revisit if:**
Nothing recorded.

---

_Recorded automatically by Orchestrate when turn 3 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"7d44f32b-1e47-4ce8-b96d-79ac5a8bb356","turn":3,"from":"answer"} -->
