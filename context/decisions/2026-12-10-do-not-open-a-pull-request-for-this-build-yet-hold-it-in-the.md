# ADR-142 — Do not open a pull request for this build yet; hold it in the session copy

**Date:** 2026-12-10 · **Status:** Superseded by ADR-144 (2026-12-10-orca-is-the-main-home-for-the-admission-decision-build-not-g.md)
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

Joseph asked whether this build was already submitted as a GitHub pull request. It was not: the code exists only in the session working copy and the zip export, and the only open-history PR in ORCA is the closed #1.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Push to ORCA and open a pull request now** | Gives a reviewable, shared record of the build immediately | Creates a second open pull request for the same code alongside Glendon's PR #15, risking drift |
| **B — Hold: do not push or open a pull request until the main home is decided** | Avoids two diverging copies of the same code | The build stays unreviewed in ORCA for now |

## Decision

No pull request is opened for this build yet. The branch is not pushed to ORCA until Joseph decides whether ORCA or Glendon's repository is the main home for the work.

## Why

Joseph asked whether a pull request existed; the answer was no, and the choice of main home was left open.

## Consequences

**Accepted costs:**
- The build has no shared review in ORCA until the home is chosen

**What this forecloses:**
- Opening a second parallel pull request for the same code before the home is settled

**Revisit if:**
Joseph chooses ORCA as the main home, or asks for a pull request in ORCA

---

_Recorded automatically by Orchestrate when turn 13 of the session “Admission Decision Screen Flow V2” finished, from what was agreed in the conversation. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"d581e4d6-04a7-4c2c-82f9-92b7f7cb2777","turn":13,"from":"conversation"} -->
