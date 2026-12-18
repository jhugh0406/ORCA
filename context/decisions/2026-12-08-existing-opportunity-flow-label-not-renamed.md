# ADR-007 — Existing flow label "[Opportunity] Update Individual Application Fields" is not renamed

**Date:** 2026-12-08 · **Status:** Accepted
**Deciders:** Joseph Hughes

## Decision

The existing flow keeps its current label. Only the new Cancel flows follow the colon naming standard (ADR-005/006).

## Related finding (checked live 2026-12-08)

Opportunity and Individual Application flows were read for conflicts with a move to Canceled. See the session record: only `[Opportunity] Update Individual Application Fields` (sets application to Canceled) and `[Opportunity] Update Opportunity Fields` (sets Cancel Date) react to the Canceled stage. No blocking conflict found; `[Opportunity] Update Person Account Fields` copies the stage to the person account, which is expected.
