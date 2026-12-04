# Admission Decision Request

Replaces the admission decision part of FormAssembly form 168 with internal screen flows. A Counselor requests a decision, the Admission Director approves, returns or rejects it, and only then is anything applied to the applicant. Decisions: ADR-008, ADR-009, ADR-013, ADR-014 (project memory).

## Data model

| Component | Purpose |
|---|---|
| `Decision_Request__c` | One request. **Master-detail child of the Admissions Individual Application** (`Individual_Application__c`), so record access follows the application (Controlled by Parent). Also links Opportunity, Applicant (Person Account), Counselor, Test Optional Exam and the Application Decision it created. |
| `PersonExamination` (record type Test Optional) | Holds the rubric: `TO_GPA__c`, `TO_Academic_Rigor__c`, `TO_Co_Curricular_Activities__c`, `TO_Extracurricular_Activities__c`, `TO_Innovation_Creativity__c`, `TO_Personal_Group_Achievements__c`, `TO_Recommendations__c`, `TO_Written_Analytical_Skills__c`, `TO_Written_Statement_of_Purpose__c` (1–4 each), `TO_Counselor_Point__c` (0/1), `Score` = sum (max 37). |
| `PersonExamination.Opportunity__c` (new) | The Opportunity the rubric belongs to. Read-only to users. |
| `PersonExamination.Test_Optional_Opportunity_Key__c` (new) | Unique text holding the Opportunity Id. The database refuses a second Test Optional exam for the same Opportunity. Written by the request flow only. |

## Flows

| Flow | What it does |
|---|---|
| `SF_Request_Admission_Decision` | Counselor button on Opportunity and Individual Application. Finds the applicant by record Id, requires an Admissions Individual Application (newest one if several), offers stage-appropriate actions, and for Test Optional decision requests shows the rubric. The rubric is pre-filled from the exam linked to this Opportunity; otherwise a new exam is created (older exams not linked to an Opportunity are never reused) (Contact + Account set, Individual Application left blank, ScoreType Actual). Saved as **Not Verified**. Any save failure rolls everything back. |
| `SF_Review_Decision_Request` | Director button. Director group only. Approve saves any adjusted scores to the exam and applies the request; Return reopens it for the Counselor (exam stays Not Verified); Reject ends it and sets the exam to **Rejected**. Comments required to return or reject. |
| `SUB_Apply_Decision_Request` | Applies an approved request: Admit / Hold / Deny create the Application Decision (Score copied from the exam); Waive Deposit and Withdraw/Cancel update the Opportunity; a linked exam is set to **Accepted** and its Verification Date is set to the approval date and time. |
| `RT_Decision_Request_Notify` | Bell notification to the Director group on submit/resubmit, to the Counselor on Return/Reject. |

A request from a member of the Admission Director group is applied immediately, flagged Applied Without Review (ADR-009).

## Access

- Profiles: Admission Staff, Admission Admin, Admission Exec, System Administrator (metadata name `Admin`). Object, tab, layout and field access on Decision Request; read-only on the two new Person Examination fields.
- Record access to Decision Requests comes from the Individual Application. Today the Admissions role has Read/Write on Admissions-role-owned applications, so every Admissions user (all counselors and Joey) can see every request. A future Director outside the Admissions role needs access to the applications.

## Deploy steps

1. Deploy `force-app` to the target org with RunLocalTests (use a Deploy session).
2. Run `scripts/apex/addAdmissionDirectorMember.apex` against the org (group membership is data).
3. Check the Individual Application button bar and the new Decision Requests related list.

## Hand-test plan (flows have no automated tests)

1. Counselor, Test Optional applicant with no exam: request Admit → new Test Optional exam (Not Verified, Opportunity set, Score = total), "Test Optional Score Report" checklist item created, request Pending, Director notified.
2. Same Opportunity again while pending → blocked.
3. Director approves with one score changed → exam updated, Verification Status Accepted and Verification Date filled in, Application Decision created with that Score, stage Accepted.
4. Applicant with an older exam not linked to any Opportunity → screen starts blank; on submit a NEW exam is created and linked to this Opportunity; the older exam is left unchanged.
5. Director returns → Counselor notified; Counselor reopens, rubric pre-filled from the same exam.
6. Director rejects → exam Rejected, Counselor notified.
7. Deny → Application Decision's Decision Authority is the Director, not the integration user.
8. Waive Deposit / Withdraw or Cancel → Opportunity updated, no Application Decision.
9. Joey submits as Counselor → applied straight away, Applied Without Review checked, exam Accepted.
10. Load a second Test Optional exam with the same Opportunity key → duplicate value error.
11. Start from an Opportunity with no Admissions Individual Application → "No Admissions Application" screen.
12. Non-Director clicks Review Decision Request → "Director Only".
