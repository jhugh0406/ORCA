# ADR-016 — Exam records are not linked to the Individual Application

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The Person Examination object could point to the Admissions Individual Application, but 831 existing records leave that field blank.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Yes, set it** | Links each exam to the application directly. | Does not match the 831 existing records. |
| **B — No, match existing records** | Matches the existing records. | No direct link from the exam to the application. |

## Decision

The exam record points only to Contact and Account, matching the existing records. It is not linked to the Individual Application.

## Why

Joseph chose to match the existing records.

## Consequences

**Accepted costs:**
- No direct link from the exam to the Individual Application.

**What this forecloses:**
- A direct exam-to-application lookup.

**Revisit if:**
Reporting needs exams tied to applications.

---

_Recorded automatically by Orchestrate when turn 5 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":5,"from":"answer"} -->
