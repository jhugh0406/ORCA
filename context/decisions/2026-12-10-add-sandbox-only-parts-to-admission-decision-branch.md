# Add the sandbox-only admission decision parts to the feature branch

- Status: Accepted
- Date: 2026-12-10
- Deciders: Glendon Jenkins

## Context
A sandbox-to-repo comparison of feature/admission-decision-v4 found three things in uozarks--revecast that the repo did not have: PersonExamination.Opportunity__c (with read grants on 5 profiles), the Admission_Director group, and the two Decision Request reports in Admission Reports.

## Decision
Add all three to the branch in one commit (602b371), pushed so PR #14 updates; nothing deployed. Fix the exam field's description so it names the current flows instead of the deleted SF_Request_Admission_Decision. Leave the AdmissionReports folder definition out so its sharing in production is not overwritten.

## Consequences
Clears PR #14 review must-fix item 1 in the repo and half of item 2 (the Director group is now shipped; membership is still added after deploy). The reports need the Admission Reports folder to exist in the target org.

## Update 2026-12-10 — superseded

A later decision replaces this one: ADR-141 (2026-12-10-reset-the-admission-decision-branch-to-the-zip-replay-only.md). Recorded automatically by Orchestrate; the text above is kept as it was written.
