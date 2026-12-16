# ADR-023 — Deploy the Cancel build to the uozarks--revecast sandbox

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The Cancel build (picklist value, 3 new flows, 4 changed flows, 1 quick action, 2 Opportunity pages) was ready to deploy.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Proceed** | Tests the build in the sandbox before any live use. | Changes the sandbox configuration. |
| **B — Don't proceed** | No change to the sandbox. | The build cannot be tested in the org. |

## Decision

Deploy the Cancel build to the uozarks--revecast sandbox.

## Why

Joseph Hughes approved the deployment.

## Consequences

**Accepted costs:**
- Sandbox metadata is changed before the pull request is merged.

**What this forecloses:**
- None recorded.

**Revisit if:**
Nothing recorded.

---

_Recorded automatically by Orchestrate when turn 3 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"7d44f32b-1e47-4ce8-b96d-79ac5a8bb356","turn":3,"from":"answer"} -->
