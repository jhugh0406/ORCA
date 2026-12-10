# ADR-145 — Apply none of Glendon's ac3e080 fixes to the ORCA branch or the sandbox

- Status: Accepted
- Date: 2026-12-10
- Deciders: Joseph Hughes

## Context
Glendon's commit ac3e080 (edit-lock validation rule LockedAfterSubmission, approver check in the Apply flow, submitter profile check in the Request flow, direct create and 4-field edit removed from Admission Staff/Admin/Exec) was never deployed and is not in ORCA. A session rebuilt it as local commit a803b57 (check-only 6/6 passed) and offered to push it to PR #2 and deploy it to uozarks--revecast.

## Decision
Apply none of these fixes. Nothing pushed to ORCA, nothing deployed. The local feature branch was reset to match ORCA (d47eb6f); the rebuild is kept only on the local, unpushed branch `parked/ac3e080-rebuild` in session d581e4d6's working folder.

## Consequences
PR #2 stays as is. Submitted Decision Requests can still be edited directly by Admission Staff, Admin and Exec users (they keep create and edit), the Apply flow does not re-check the approver, and the Request flow does not check the submitter's profile. Supersedes the ADR-138 and ADR-139 intent and ADR-137 for the ORCA build unless revisited.
