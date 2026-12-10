# ADR-143 — ORCA is the main home for the admission decision build; open its pull request there

**Date:** 2026-12-10 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-142 (hold the build in the session copy)

## Context

The build (feature/admission-decision-v4) existed only in the session working copy and the zip export. Glendon Jenkins had replayed it into gjenkins-glitch/revecast-orchestrate (PR #15). Two open pull requests for the same code risk drift.

## Decision

jhugh0406/ORCA is the main home for this work. Push feature/admission-decision-v4 to ORCA and open a pull request into main. Nothing is merged and nothing changes in the org.

## Consequences

- Glendon's PR #15 in gjenkins-glitch/revecast-orchestrate becomes a secondary copy; his later fixes (ac3e080, 602b371) need to be brought into ORCA if they are kept.
- Revisit if the team decides to consolidate in Glendon's repository instead.
