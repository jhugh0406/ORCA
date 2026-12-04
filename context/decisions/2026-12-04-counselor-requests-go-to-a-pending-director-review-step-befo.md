# ADR-002 — Counselor requests go to a Pending Director Review step before any Application Decision is created

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The existing flow applies a decision the moment an Application Decision is created, so creating it directly would bypass the Director.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Create the Application Decision directly from the Counselor's screen** | Fewer steps | Applies the decision before the Director sees it |
| **B — Create a Decision Request with status Pending Director Review, and create the Application Decision only on Director app…** | Keeps the Director's review in place | Adds an object and a review flow |

## Decision

The Counselor's submission creates a Decision Request with status Pending Director Review. The Application Decision is created only when the Director approves.

## Why

Decisions must not be applied before Director review.

## Consequences

**Accepted costs:**
- An extra object and a review screen flow to build and maintain

**What this forecloses:**
- Creating Application Decisions directly from the Counselor's screen

**Revisit if:**
The existing flow is changed so it does not act on creation

---

_Recorded automatically by Orchestrate when turn 2 of the session “Admission Decision Screen Flow” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"fa38b0ba-c2a9-44b2-9490-42a189675a1a","turn":2,"from":"conversation"} -->
