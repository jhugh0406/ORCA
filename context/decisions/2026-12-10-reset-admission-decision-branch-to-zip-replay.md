# Reset the admission decision branch to the zip replay only

- Status: Accepted (supersedes "Add the sandbox-only admission decision parts to the feature branch" and the PR #14 fixes 1–3 commit as branch content)
- Date: 2026-12-10
- Deciders: Glendon Jenkins

## Decision
Delete feature/admission-decision-v4 in gjenkins-glitch/revecast-orchestrate and recreate it at c6f3727, so it holds only the 15 commits replayed from the ORCA zip export. Open a new PR (#15) into main to replace PR #14.

## Consequences
- 602b371 (sandbox-only parts), ac3e080 (fixes 1–3) and the 3 project-memory sync commits are no longer on any branch.
- PR #14 is closed.
- The branch depends on PersonExamination.Opportunity__c and the Admission_Director group, but no longer contains them.
