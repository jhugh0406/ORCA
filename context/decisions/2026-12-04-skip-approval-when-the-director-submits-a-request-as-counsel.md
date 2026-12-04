# ADR-012 — Skip approval when the Director submits a request as Counselor

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Joey Hughes is both the Director and a Counselor, so a request he submits would need approval from himself.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — A backup approver** | Keeps a review step for every request | Needs another named approver |
| **B — Joey approves his own** | No extra person needed | Self-approval defeats the review |
| **C — Skip approval for Joey** | Avoids self-approval without a backup approver | Director's own requests bypass review |

## Decision

When Joey Hughes submits a request as Counselor, it is applied without review, flagged Applied Without Review so it appears in reports.

## Why

Joseph Hughes chose to skip approval for Joey rather than name a backup approver.

## Consequences

**Accepted costs:**
- Director-submitted requests have no second review, so they appear only in the Applied Without Review report

**What this forecloses:**
- A backup approver for the Director's own requests

**Revisit if:**
A second Director is appointed, or the Applied Without Review report shows regular misuse

---

_Recorded automatically by Orchestrate when turn 3 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":3,"from":"answer"} -->
