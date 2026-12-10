# ADR-144 — ORCA is the main home for the admission decision build, not Glendon's repository

**Date:** 2026-12-10 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-142 (2026-12-10-do-not-open-a-pull-request-for-this-build-yet-hold-it-in-the.md)

## Context

Keeping two open pull requests for the same code risks the two copies drifting apart, so a single main home had to be chosen.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — ORCA as the main home** | One place for the code; avoids drift between two pull requests | Glendon's repository loses its open pull request and his fixes must be moved across |
| **B — Glendon's repository as the main home** | Keeps the work where Glendon is already working | Two open pull requests for the same code could drift apart |

## Decision

ORCA is the main home for this work. Feature branch feature/admission-decision-v4 is pushed to ORCA and a pull request is opened into main, without merging.

## Why

Joseph chose ORCA so the same code is not kept in two open pull requests.

## Consequences

**Accepted costs:**
- Glendon's fixes in his repository (ac3e080, 602b371) must be pushed to the ORCA branch or sent as files before the work is complete
- Glendon's pull request #15 is to be closed

**What this forecloses:**
- Keeping parallel open pull requests for this build in two repositories

**Revisit if:**
Glendon needs to keep working in his own repository and cannot move his changes to ORCA

---

_Recorded automatically by Orchestrate when turn 13 of the session “Admission Decision Screen Flow V2” finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"d581e4d6-04a7-4c2c-82f9-92b7f7cb2777","turn":13,"from":"answer"} -->
