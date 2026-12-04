# ADR-015 — Test Optional scores are written to Person Examination at submit, then verified

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The Counselor's rubric needed a home, and the scores were first planned for the Decision Request object.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — At submit, then verified** | Scores are saved once the Counselor submits; the Director verifies the same record. | Requires the exam record to be updated through the approval step. |
| **B — Scored separately first** | Keeps scoring apart from the exam record until later. | Adds a separate step and a second place for the same scores. |

## Decision

Write the rubric to the Test Optional Person Examination record at submit with Verification Status 'Not Verified'. The Director edits the same record: Approve sets 'Accepted', Reject sets 'Rejected', and Return leaves it for the Counselor.

## Why

Joseph chose this as the recommended option.

## Consequences

**Accepted costs:**
- The exam record changes status across the approval step.

**What this forecloses:**
- Keeping rubric scores on the Decision Request object.

**Revisit if:**
The Director needs to score requests before the exam record exists.

---

_Recorded automatically by Orchestrate when turn 5 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":5,"from":"answer"} -->
