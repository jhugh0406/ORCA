# ADR-011 — Cancel requests will not add a value to the Requested Outcome picklist yet

**Date:** 2026-12-15 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Adding a Cancel value to Requested Outcome was requested. A Design session cannot change org metadata, and a flow check found that the Apply Decision Request flow would break on a Cancel value.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Add the Cancel picklist value now in this Design session** | Completes the request in one step | Design sessions cannot change org metadata, and the Apply flow would fail on a Cancel request |
| **B — Defer the picklist value to a Build session, after the Apply flow gets a Cancel branch** | Keeps the org consistent and the Apply flow safe, and follows the metadata rule | The value is not available until a later session |

## Decision

Do not add the Cancel value to Requested Outcome in this session. Add it in a Build session, together with a Cancel branch in the Apply Decision Request flow.

## Why

A picklist value is org metadata, which this session type cannot change. The flow check showed that a Cancel request would reach the Apply flow and try to create an Application Decision with the value Cancel, which breaks the rule that Cancel never touches Application Decision.

## Consequences

**Accepted costs:**
- Cancel requests cannot be submitted until the Build session is done

**What this forecloses:**
- Adding the Cancel value without first changing the Apply flow

**Revisit if:**
The Apply Decision Request flow gains a Cancel branch, or the Cancel path is redesigned

---

_Recorded automatically by Orchestrate when turn 10 of the session “Cancellation Screen Flow” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":10,"from":"conversation"} -->
