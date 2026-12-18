# ADR-027 — Build a notification for Cancel requests stuck in Pending Director Review

**Date:** 2026-12-18 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

A Director can close the Cancel Now screen without applying, leaving the request stuck in Pending Director Review with no reminder.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Build a notification for stuck requests** | Directors are reminded of requests left unapplied | Adds a flow change |
| **B — Take no action on stuck requests** | Simpler flow | Requests can be silently forgotten |

## Decision

Build a notification that alerts Directors when a request is saved as Pending Director Review but not applied, including requests flagged Applied Without Review.

## Why

Joseph Hughes asked for the notification when answering the review findings.

## Consequences

**Accepted costs:**
- Additional flow logic to maintain

**What this forecloses:**
- Stuck Cancel requests going unnoticed

**Revisit if:**
Notification volume becomes a nuisance

---

_Recorded automatically by Orchestrate when turn 2 finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"74e9b53f-dabf-4627-ab03-d80813963e9f","turn":2,"from":"conversation"} -->
