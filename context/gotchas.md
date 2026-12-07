# Gotchas

Things that will bite you on this project. Append; do not delete.

- 2026-12-04: The System Administrator profile's metadata name is `Admin`. A file named "System Administrator.profile-meta.xml" validates but targets the wrong profile.
- 2026-12-04: `Opportunity_Update_Individual_Application_Fields` upserts a Deny Application Decision when the stage becomes Denied and sets Decision Authority to a hard-coded integration user. Anything that creates a Deny decision must reset Decision Authority afterwards (SUB_Apply_Decision_Request does).
- 2026-12-04: The existing Application Decision flow only acts when the Individual Application is the Admissions record type (hard-coded record type Id). The Decision Request flows pick the application with Category = 'Admissions'.
- 2026-12-04: Group membership (Joey Hughes in Admission_Director) is data, not metadata. After deploy, run scripts/apex/addAdmissionDirectorMember.apex.

- 2026-12-04: Decision_Request__c is master-detail to IndividualApplication, so it cannot have an owner sharing rule or a "Mine" list view, and Individual_Application__c cannot appear in profile fieldPermissions. Director access to requests comes from Individual Application access (Admissions role sharing rule).
- 2026-12-04: One Test Optional exam per Opportunity is enforced by the unique field PersonExamination.Test_Optional_Opportunity_Key__c (Opportunity Id). Anything that links an exam to an Opportunity must set that key too, or the rule is bypassed.
- 2026-12-04: `[Person Examination] Update Person Examination Fields` (before-save) keeps the old Score and Verification Status when the FormAssembly integration user (hard-coded Id) updates an Accepted exam.
- 2026-12-04: A Bash command whose text contains the deploy-start command (even inside a heredoc) trips the permission-backup hook. Write such text with the file tool.

- 2026-12-04: Since ADR-017 the Counselor flow never reuses a Test Optional exam that has no Opportunity link; it creates a new one. Applicants with older unlinked exams therefore get a second exam (and a second "Test Optional Score Report" checklist item from the existing automation).
- 2026-12-04: Reject also sets the exam's Verification Date (with status Rejected), not only Approve. Change SF_Review_Decision_Request if the date should mean "accepted on" only.

- 2026-12-04: Deployed to uozarks--revecast from feature/admission-decision-request (deploy 0Afh8000000aWqzCAE, 44 components, 18/18 tests); Joey Hughes added to Admission_Director. PR #1 is still unmerged, so main does not yet match the sandbox. Salesforce also gave Decision_Request__c access automatically to admin-type profiles not in the build (uOzarks System Administrator, Integration Administrator, and read on 4 integration-user profiles).

- 2026-12-07: Requested Action labels were shortened (Hold, Cancel; screen choices Cancel / Waive deposit / Hold), but the stored values are still `Hold` and `Withdraw or Cancel`. Flow conditions match the stored value, and the bell notifications and admission@ozarks.edu emails merge the stored value, so they still say "Withdraw or Cancel". The flow generator scripts live in the session work folder (gen/), not in the repo.
