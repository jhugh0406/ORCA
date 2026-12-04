# ADR-013 — Test Optional rubric scores live on Person Examination (Test Optional record type), not on Decision Request

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** the rubric-field part of ADR-009 / the first Build of PR #1 (rubric fields on Decision_Request__c)

## Context
The first build (PR #1, not deployed) put the 9 rubric scores, the Counselor-supports checkbox and a Total Score on Decision_Request__c. The org already records Test Optional rubrics on PersonExamination, record type Test_Optional (831 records), with fields TO_GPA__c, TO_Academic_Rigor__c, TO_Co_Curricular_Activities__c, TO_Extracurricular_Activities__c, TO_Innovation_Creativity__c, TO_Personal_Group_Achievements__c, TO_Recommendations__c, TO_Written_Analytical_Skills__c, TO_Written_Statement_of_Purpose__c, TO_Counselor_Point__c, TO_Counselor_Interviewer__c; Score holds the total (verified equal to the sum on 200 of 200 sampled records).

## Decision
Rubric scores are written to a PersonExamination record of the Test Optional record type. Decision_Request__c no longer carries rubric fields.

## Consequences
- Decision_Request__c rubric fields are removed from the build; the flows read/write PersonExamination instead.
- Creating a PersonExamination fires the org's existing flow that creates a "Test Optional Score Report" Document Checklist Item on the applicant's future-term Admissions applications.
- Open sub-choices (timing, reuse of an existing exam, linking to the application) are being settled in the same session.
