# ADR-017 — Exam picked by Opportunity only; Director approval sets Accepted plus Verification Date

- Status: Accepted (amends ADR-014 / ADR-015 exam selection)
- Date: 2026-12-04
- Deciders: Joseph Hughes

## Decision
- The Counselor flow picks the Test Optional exam in two steps only: (1) the exam already linked to this Opportunity; (2) otherwise create a new one. The earlier middle step (reuse the applicant's newest Test Optional exam not linked to any Opportunity) is removed.
- When the Director approves, the exam's Verification Status is set to the existing value **Accepted** (no new "Verified" picklist value), and its Verification Date is set to the approval date/time.

## Rationale
Accepted is the value the org's existing Person Examination flows already treat as verified, so the checklist automation keeps working without changes.
