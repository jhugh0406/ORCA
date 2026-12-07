# ADR-023 — Rename decision options to Cancel, Waive deposit and Hold for counselors

**Date:** 2026-12-07 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Counselors saw wording like 'Be cancelled', 'Withdrawn' and 'Need more information' that did not match the outcomes. The labels needed to match the actions shown on the request screen and records.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Keep the existing wording** | No change to the screens or records | Labels stay confusing and mismatched across screens and list views |
| **B — Rename the labels to Cancel, Waive deposit and Hold** | Clear, short labels that match the records and list views | Notifications and emails still print the stored values until they are changed |

## Decision

Counselor-facing labels are changed to Cancel (was Be cancelled or Withdraw), Waive deposit (was Have their deposit waived) and Hold (was Hold, need more information). Only labels change; stored values stay the same.

## Why

Joseph Hughes asked for the wording to be changed to these short labels.

## Consequences

**Accepted costs:**
- Notification and email messages still show the old stored values such as 'Withdraw or Cancel' until they are updated

**What this forecloses:**
- Using the stored values as the visible labels

**Revisit if:**
Notifications or emails are changed to show the new labels, or the labels need to differ again

---

_Recorded automatically by Orchestrate when turn 13 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":13,"from":"answer"} -->
