# ADR-018 — Cancel decision emails reuse the existing Decision Request email flow with a Cancel branch

**Date:** 2026-12-16 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Admission staff need an email to Admission when a Cancel request is approved. The existing Notify Admission Office flow already fires on any Decision Request approval, so it would send Admit/Hold/Deny wording for a Cancel unless changed.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Build a separate Cancel email flow** | Keeps Cancel isolated from the existing flow | Duplicates recipients, sender and failure handling |
| **B — Add a Cancel branch to the existing Notify Admission Office flow** | One place for the Admission email, same layout and failure handling | Touches a live flow that already runs for every approval |

## Decision

Add a Cancel branch to the existing Notify Admission Office flow, using the subject 'Admission cancellation approved: <Applicant>', with the same recipient, sender, failure handling and links, and no rubric score line.

## Why

Joseph asked for the Cancel email to mirror the Decision Request email to Admission.

## Consequences

**Accepted costs:**
- The live flow must be changed and tested carefully
- Cancel wording needs confirmation before build

**What this forecloses:**
- A separate Cancel-only email flow

**Revisit if:**
Admission asks for different recipients or content for Cancel emails, or the rubric line is needed for Cancel.

---

_Recorded automatically by Orchestrate when turn 13 of the session “Cancellation Screen Flow” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"5f4882b4-68ee-41b4-a9ac-3068ca436ade","turn":13,"from":"conversation"} -->
