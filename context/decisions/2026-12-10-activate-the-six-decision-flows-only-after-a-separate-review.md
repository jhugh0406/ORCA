# ADR-146 — Activate the six decision flows only after a separate, reviewed step, not in the quick deploy

**Date:** 2026-12-10 · **Status:** Superseded by ADR-148 (2026-12-10-activate-the-six-decision-flows-in-production-through-the-ap.md)
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The quick deploy to production succeeded but the six new flows landed as Drafts, so the request and review screens are not live. The approved command did not include activation, and whether the Draft status was intentional is still unconfirmed.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Activate the flows in Setup** | Immediate, simple, no new deploy needed | Manual change in production outside the reviewed package, harder to trace |
| **B — Follow-up deploy that sets the flows Active** | Traceable and repeatable, goes through the same review | Needs another deploy approval and a check of the branch flow XML first |

## Decision

Do not activate the six flows as part of the completed quick deploy. Check the branch flow XML status first, then activate them through a follow-up deploy that the person approves.

## Why

The approval covered exactly the approved quick-deploy command; activation was not part of it, and the person asked for a report before any further change.

## Consequences

**Accepted costs:**
- The Admission Decision button is live but the request and review screens behind it are not, until the follow-up deploy

**What this forecloses:**
- Activating the flows in production without a further approval

**Revisit if:**
The branch flow XML shows the flows were intended to be Active, or the person chooses Setup activation instead.

---

_Recorded automatically by Orchestrate when turn 4 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"2fcf2dd3-7dc2-4ea2-855f-dfc2aadc5324","turn":4,"from":"answer"} -->
