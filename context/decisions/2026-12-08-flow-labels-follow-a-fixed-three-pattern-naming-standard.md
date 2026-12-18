# ADR-006 — Flow labels follow a fixed three-pattern naming standard

**Date:** 2026-12-08 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Flows were named inconsistently, making their type and object hard to see at a glance, and the Cancel work needed a clear convention.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Apply the standard to flow labels** | Type and object are visible from the label alone. | Existing flows with other names are out of step until renamed. |
| **B — Leave labels as they are** | No rename risk to existing references. | Inconsistent naming continues. |

## Decision

Flow labels follow these patterns: Screen Flow as `[Screen Flow]: <Flow Name>`, Autolaunched as `[Autolaunched]: <Flow Name>`, and Record Triggered as `[<Object Name>]: <Flow Name>`. The standard applies to labels only, since API names cannot contain brackets or colons.

## Why

Joseph Hughes set the standard for all flow names.

## Consequences

**Accepted costs:**
- Existing flows such as `[Opportunity] Update Individual Application Fields` do not match until renamed, and renaming needs a check for label references.

**What this forecloses:**
- Free-form flow labels for new flows.

**Revisit if:**
Salesforce changes its label or API name rules, or the standard proves hard to follow.

---

_Recorded automatically by Orchestrate when turn 6 of the session “Cancellation Screen Flow” finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":6,"from":"answer"} -->
