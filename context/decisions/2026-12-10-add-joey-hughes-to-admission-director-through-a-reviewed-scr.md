# ADR-147 — Add Joey Hughes to Admission_Director through a reviewed script, not by hand in production

**Date:** 2026-12-10 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

After the deploy, Joey Hughes was not yet a member of the Admission_Director group, and nothing in the deployed package adds members.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Run the group-add script from the branch** | Repeatable, reviewed, matches how the rest of the build is applied | Needs a separate approval to run |
| **B — Add the member manually in Setup** | Quick | Not traceable to the repository |

## Decision

Joey Hughes is added to Admission_Director by running the group-add script from the branch, once the person approves it.

## Why

The deployed package does not add members, so a separate, traceable step is needed.

## Consequences

**Accepted costs:**
- Joey Hughes cannot act as Director until that step runs

**What this forecloses:**
- Adding group members by hand in production without a record

**Revisit if:**
The person prefers a manual add in Setup for this one member.

---

_Recorded automatically by Orchestrate when turn 4 finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"2fcf2dd3-7dc2-4ea2-855f-dfc2aadc5324","turn":4,"from":"conversation"} -->
