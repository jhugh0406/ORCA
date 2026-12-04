# ADR-010 — Use a custom Director screen flow for the approval step, not a standard Approval Process

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Needed a way for the Director to review Counselor decision requests before any Application Decision is created.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Standard Approval Process** | Built-in approve/reject buttons, history and email notifications | Only Approve and Reject, so a Return option does not fit; locks the request while it waits |
| **B — Flow-based approval** | More control than the standard process | More build effort with no clear gain here |
| **C — Custom Director screen flow** | Supports Approve, Return and Reject, rubric adjustment and the tailored outcome handling | More to build and maintain than the standard approval |

## Decision

The Director's approval step is a custom Director review screen flow, with a notification flow alongside it.

## Why

Joseph Hughes chose it after the standard approval options were discussed, so Return and Reject can be kept as separate choices.

## Consequences

**Accepted costs:**
- More flows to build and maintain than the standard approval would need

**What this forecloses:**
- Using the standard Approval Process for this step

**Revisit if:**
Salesforce's standard approval adds a Return option, or the custom flow proves hard to maintain

---

_Recorded automatically by Orchestrate when turn 3 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":3,"from":"answer"} -->
