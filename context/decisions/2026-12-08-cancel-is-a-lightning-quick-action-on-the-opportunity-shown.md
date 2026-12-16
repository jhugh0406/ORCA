# ADR-001 — Cancel is a Lightning quick action on the Opportunity, shown only on six stages

**Date:** 2026-12-08 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

A Cancel process was being designed for Opportunities, and the button had to be placed on the Opportunity Lightning layout.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Lightning quick action of type Flow, visible only on allowed stages** | Matches the requirement for a Cancel button on the layout; stage visibility hides it from ineligible stages; the flow keeps a stage check as a backstop. | Needs dynamic actions and a highlights panel set up; visibility rules only hide the button and do not block it. |

## Decision

Build Cancel as a Lightning quick action of type Flow on the Opportunity layout, shown only on Application Complete, Hold, Accepted, Denied, Deposited and Registered, with the flow repeating the stage check and access given through a permission set.

## Why

The person asked for a Cancel button on the Opportunity Lightning layout and the process was reviewed on that basis.

## Consequences

**Accepted costs:**
- Dynamic actions and a highlights panel must be configured
- The flow must duplicate the stage check because visibility rules do not block the action

**What this forecloses:**
- Access tied to profiles rather than a permission set

**Revisit if:**
The org does not use dynamic actions or the highlights panel

---

_Recorded automatically by Orchestrate when turn 1 of the session “Cancellation Screen Flow” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":1,"from":"conversation"} -->
