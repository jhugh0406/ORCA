# ADR-001 — Build the admission decision flow as an internal screen flow inside Salesforce, not FormAssembly

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

The original design used a FormAssembly form, but the person asked for everything to run directly in Salesforce.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — FormAssembly form feeding Salesforce** | Existing form already in use | Adds an external step and an integration to maintain |
| **B — Internal screen flow launched from the Opportunity page** | Guides the Counselor inside Salesforce and passes the record Id directly | Requires rebuilding the form as flow screens |

## Decision

The decision process is built as an internal screen flow in Salesforce. The FormAssembly form is no longer part of the flow.

## Why

The person asked for an internal screen flow that guides in Salesforce directly.

## Consequences

**Accepted costs:**
- The existing FormAssembly form is replaced by new screens to build

**What this forecloses:**
- Using the FormAssembly form as the entry point

**Revisit if:**
The Counselor team needs an external form for applicants

---

_Recorded automatically by Orchestrate when turn 2 of the session “Admission Decision Screen Flow” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"fa38b0ba-c2a9-44b2-9490-42a189675a1a","turn":2,"from":"conversation"} -->
