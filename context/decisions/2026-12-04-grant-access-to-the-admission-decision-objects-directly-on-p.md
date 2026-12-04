# ADR-011 — Grant access to the admission decision objects directly on profiles, not through permission sets

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Needed to decide how Counselors and the Director receive access to the new objects, fields and flows.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Permission sets assigned by profile** | Easier to change access for a group without touching the profile | An extra layer to manage |
| **B — Profiles directly** | Simpler, with access set in one place | Changing access means editing the profile itself |

## Decision

Object, field, tab and flow access is granted directly on the profiles Admission Staff, Admission Admin, Admission Exec and System Administrator.

## Why

Joseph Hughes chose profiles directly.

## Consequences

**Accepted costs:**
- Access changes are made on the profile itself rather than in a separate permission set

**What this forecloses:**
- Using permission sets for this access

**Revisit if:**
More user groups need different access to the same objects

---

_Recorded automatically by Orchestrate when turn 3 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":3,"from":"answer"} -->
