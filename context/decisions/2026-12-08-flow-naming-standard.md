# ADR-005 — Flow naming standard

**Date:** 2026-12-08 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Decision

Flow labels follow these patterns:
- Screen Flow: `[Screen Flow]: <Flow Name>`
- Autolaunched: `[Autolaunched]: <Flow Name>`
- Record Triggered: `[<Object Name>]: <Flow Name>`

## Applied to the Cancel build (proposed names)

- `[Screen Flow]: Cancel Request` (counselor)
- `[Screen Flow]: Cancel Director Review`
- `[Screen Flow]: Cancel Reinstate`
- `[Autolaunched]: Apply Cancel Approval`
- `[Autolaunched]: Notify Director Group`
- `[Autolaunched]: Send Ozarks Admission Email`
- `[Opportunity]: Restore Application Status On Reinstate` (record-triggered)

## Notes

- Brackets and colons are allowed in the flow label only; API names use underscores.
- The existing flow is labeled `[Opportunity] Update Individual Application Fields` (no colon). Renaming it is not yet decided.
