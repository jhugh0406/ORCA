# ADR-025 — Review button on a Cancel request opens the Cancel review screens directly

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-015 (2026-12-16-cancel-has-no-reinstate-review-flow-gets-a-cancel-guard.md)

## Context

The Review button on a Cancel request sent the Director to a stop screen with a link to the Cancel review, which the Director found to be a redirect and asked to remove.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Keep the stop screen with a link to the Cancel review** | No change to the Review flow needed | Director has to click through a second time; the person said this is the wrong experience |
| **B — Open the Cancel review screens directly from the Review flow for Cancel requests** | Director reaches Approve or Reject in one step | The Review flow now carries Cancel screens inside it |

## Decision

For Cancel requests, the Review Decision Request flow runs the Cancel Director Review screens itself, and the old stop screen and its link are removed. Cancel requests still never reach the Apply Decision Request flow.

## Why

The person asked for the Review button to take the Director to the correct screen rather than redirect them.

## Consequences

**Accepted costs:**
- The Review flow now contains Cancel screens, so it is larger to maintain

**What this forecloses:**
- Using a redirect or stop screen from the Review button for Cancel requests

**Revisit if:**
The Cancel review is moved to its own button or the screens are shared differently

---

_Recorded automatically by Orchestrate when turn 5 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"7d44f32b-1e47-4ce8-b96d-79ac5a8bb356","turn":5,"from":"answer"} -->
