# ADR-022 — Cancel build committed to feature/cancel-request, not main

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The session was set to main, but commits straight to main are blocked.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — feature/cancel-request** | Allowed branch; allows review through a pull request before merge. | Not live until merged and deployed. |
| **B — Don't commit** | No repository change yet. | Leaves the build unsaved. |

## Decision

Commit the Cancel build to the branch feature/cancel-request and open a pull request into main.

## Why

Joseph Hughes chose the feature branch when asked where the build should be committed.

## Consequences

**Accepted costs:**
- The work is not live until the pull request is reviewed, merged and deployed.

**What this forecloses:**
- Committing the Cancel build directly to main.

**Revisit if:**
Nothing recorded.

---

_Recorded automatically by Orchestrate when turn 3 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"7d44f32b-1e47-4ce8-b96d-79ac5a8bb356","turn":3,"from":"answer"} -->
