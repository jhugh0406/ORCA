# ADR-008 — Application Decision records only for Admit, Hold and Deny; remaining design rules

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context
Design v3 left five questions open before Build.

## Decision
1. Only Admit, Hold and Deny create an Application Decision record. Waive deposit and Withdrawn/Cancel only update the Opportunity on Director approval.
2. "Need more info" maps to Hold.
3. The Counselor's 1 rubric point is awarded when the Counselor supports admission (a Counselor choice, not just entering a comment). Max Total Score stays 37.
4. Return reopens the request for the Counselor to edit; Reject ends it.
5. The decision button is also added to Lightning record pages (in addition to all layouts and record types).

## Consequences
- The existing decision-applying flow needs no extension for Waive deposit or Withdrawn/Cancel; the approval flow updates the Opportunity directly.
- The rubric screen needs a "Counselor supports admission" checkbox.
