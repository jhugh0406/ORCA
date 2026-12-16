# ADR-017 — Director approval step for Cancel sends a bell and an email

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-016 (2026-12-16-cancel-director-approval-step-also-sends-an-email.md)

## Context

The Director approval step for a Cancel request needed a notification. Orchestrate found an existing Notify Director flow that sends bell and email to Director group members, but its link and wording target the Review flow, which Cancel must avoid.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Bell notification only** | Matches the earlier decision for the Director step. | Directors may miss pending Cancel requests unless they are in Salesforce. |
| **B — Bell and email** | Directors are alerted even when not logged in; the email already exists in the Notify Director flow. | Requires a Cancel branch in Notify Director so the link and wording are correct. |

## Decision

When a Cancel request is submitted, the Director group gets both a bell notification and an email, both linking to the Cancel review screen flow.

## Why

The person asked for an email notification on the Director approval step.

## Consequences

**Accepted costs:**
- Notify Director needs a Cancel branch before build
- Email deliverability in the sandbox is not yet checked

**What this forecloses:**
- Bell-only notification for the Cancel Director step

**Revisit if:**
Director emails prove undeliverable or create too much noise.

---

_Recorded automatically by Orchestrate when turn 13 of the session “Cancellation Screen Flow” finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":13,"from":"answer"} -->
