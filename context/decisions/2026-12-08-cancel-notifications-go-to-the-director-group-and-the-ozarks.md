# ADR-002 — Cancel notifications go to the Director group and the Ozarks Admission address

**Date:** 2026-12-08 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The person asked for Cancel notifications to reach the Director group and Ozarks Admission.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Notify the Director group and the Ozarks Admission address** | Matches the requirement; the group is resolved at run time so membership changes are picked up. | Flow cannot email a public group directly; the org-wide address is not open to all profiles. |

## Decision

Cancel notifications go to the Director group and to Ozarks Admission (admission@ozarks.edu), with a dedicated custom notification type for the Director bell.

## Why

The person specified these recipients for Cancel notifications.

## Consequences

**Accepted costs:**
- Flow must loop through group members or use a custom notification with member user Ids
- Profiles or running context must be allowed to send from the org-wide address
- A new custom notification type must be created

**What this forecloses:**
- Notifying a single named user in place of the group

**Revisit if:**
Group membership grows beyond what a run-time lookup handles, or the org-wide address cannot be opened to the sending profiles

---

_Recorded automatically by Orchestrate when turn 1 of the session “Cancellation Screen Flow” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":1,"from":"conversation"} -->
