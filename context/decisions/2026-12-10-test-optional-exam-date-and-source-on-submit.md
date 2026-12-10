# Test Optional exam gets Examination Date and Source on submit

- Status: Accepted
- Date: 2026-12-10
- Deciders: Joseph Hughes

## Decision
When a Counselor submits the Request Admission Decision screen for a Test Optional applicant, the Test Optional Person Examination gets:
- Examination Date = the Interview Date (stored at 17:00 GMT, midday Central, like existing exams). If Interview Date is blank, today's date is used.
- Source = High School Transcript (HST).

## Consequences
Every Test Optional exam created or updated by the screen has an Examination Date. Deployed to uozarks--revecast as flow v7 and pushed to ORCA PR #2.
