# Gotchas

Things that will bite you on this project. Append; do not delete.

- 2026-12-04: The System Administrator profile's metadata name is `Admin`. A file named "System Administrator.profile-meta.xml" validates but targets the wrong profile.
- 2026-12-04: `Opportunity_Update_Individual_Application_Fields` upserts a Deny Application Decision when the stage becomes Denied and sets Decision Authority to a hard-coded integration user. Anything that creates a Deny decision must reset Decision Authority afterwards (SUB_Apply_Decision_Request does).
- 2026-12-04: The existing Application Decision flow only acts when the Individual Application is the Admissions record type (hard-coded record type Id). The Decision Request flows pick the application with Category = 'Admissions'.
- 2026-12-04: Group membership (Joey Hughes in Admission_Director) is data, not metadata. After deploy, run scripts/apex/addAdmissionDirectorMember.apex.
