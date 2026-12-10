# ADR-149 — Auto-admit flows are not to be activated for JLC students without sign-off

**Date:** 2026-12-10 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Review found that the second auto-admit flow has no JLC check, so JLC students would be admitted on GPA alone, skipping the human review they get today.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Keep JLC students on manual review** | Preserves the existing human review step for JLC applicants | Requires adding the JLC filter to the second flow before activation |
| **B — Auto-admit JLC students** | Faster admission for qualifying JLC applicants | Skips JLC-specific review and the Director approval step, and no downstream flow treats JLC students differently |

## Decision

Keep JLC students on manual review: add the JLC_Student__c = false filter to the second auto-admit flow before it is activated. Auto-admitting JLC students requires written sign-off from the JLC and admissions team and the Director first.

## Why

Not stated explicitly by the person; the review was requested to determine whether auto-admitting JLC students has repercussions, and the findings were accepted as the basis for this recommendation.

## Consequences

**Accepted costs:**
- JLC students keep the slower manual review path

**What this forecloses:**
- Activating the second auto-admit flow as built, with no JLC filter

**Revisit if:**
The JLC and admissions team confirm in writing that JLC review is not required and the Director approves auto-admit for JLC students

---

_Recorded automatically by Orchestrate when turn 1 finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"c8af228e-80c1-44af-98ec-54a9c4c8a9a5","turn":1,"from":"conversation"} -->
