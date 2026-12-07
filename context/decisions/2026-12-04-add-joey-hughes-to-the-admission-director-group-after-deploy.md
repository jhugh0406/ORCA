# ADR-020 — Add Joey Hughes to the Admission Director group after deploy

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Without a group member, nobody can approve requests in the Director screen.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Yes, add Joey (Recommended)** | Lets the Director approve requests straight after deploy. | Adds a membership record to the org. |
| **B — Not now** | Deploys only, leaving membership to be set later. | Nobody can approve requests until membership is added. |

## Decision

Run the branch script to add Joey Hughes to the Admission Director group after the deploy.

## Why

Joseph Hughes wanted the Director screen usable immediately after deploy.

## Consequences

**Accepted costs:**
- One group membership record is created in the sandbox.

**What this forecloses:**
- None recorded.

**Revisit if:**
A different person should hold the Director role.

---

_Recorded automatically by Orchestrate when turn 9 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":9,"from":"answer"} -->
