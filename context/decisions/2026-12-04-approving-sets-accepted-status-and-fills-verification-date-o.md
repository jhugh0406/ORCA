# ADR-018 — Approving sets Accepted status and fills Verification Date on the exam

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The flow needed a status value for an exam once the Director approves it, and the org already has an existing verified-type value.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Accepted** | Uses the existing value the org already treats as verified; the existing checklist automation keeps working and no picklist value is added. | Two existing exam flows react only to Accepted, so nothing new is introduced but the meaning is shared with them. |
| **B — Add a new 'Verified' value** | A distinct status that clearly marks Director-verified exams. | Requires changing the two existing exam flows to treat Verified the same as Accepted. |

## Decision

When the Director approves, set the exam's Verification Status to Accepted and fill Verification Date with the approval date and time.

## Why

Joseph chose the recommended option, which keeps existing automation working without adding a new value.

## Consequences

**Accepted costs:**
- Verification Date is also filled when a request is rejected, with status Rejected, unless it is later removed from Reject.

**What this forecloses:**
- Adding a separate 'Verified' status value for Director-approved exams.

**Revisit if:**
The org needs to distinguish Director-verified exams from other accepted exams.

---

_Recorded automatically by Orchestrate when turn 7 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":7,"from":"answer"} -->
