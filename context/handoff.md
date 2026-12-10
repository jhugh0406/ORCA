# Handoff

Notes for whoever picks this up next. Write anything you like outside the block below; Orchestrate
only ever rewrites the block between its markers.

<!-- orchestrate:session-state:start -->
<!-- Written by Orchestrate at the end of each session. Edits inside this block are
     replaced next session; anything OUTSIDE it is yours and is never touched. -->
### Engagement state — 2026-12-10
**Status:** blocked — ━━ Build status (auto-checked from tool results — deploy = sf CLI exit, not runtime effect) ━━ • Code committed: yes (branch feature/admiss…

**Done this session**
- ━━ Build status (auto-checked from tool results — deploy = sf CLI exit, not runtime effect) ━━ • Code committed: yes (branch feature/admission-decision-v4) • Pushed to GitHub: yes • Validated (sf deploy validate): NOT verified • Deployed t…

**Open items**
- Activation package not saved to repo; exists only in session working folder
- No end-to-end hand test run in production (request, review, Secondary self-approval block)
- Glendon's ac3e080 fixes not in this package and not deployed to sandbox
- PR #15 review of Screen_Flow_Review_Decision_Request (v8) and Screen_Flow_Request_Admission_Decision (v6) not performed
- Must-fix 3: production Person Examination flow v2 retrieve and diff, then merge
- Must-fix 4: Opportunity layout and two Lightning pages production retrieve; add only the button
- Should-fix items from PR #14 review remain open
- Production state of Admission Reports folder, groups, exam field unverified; sandbox sharing of reports folder unchecked

**Decisions**
- Rebecca is backup approver for Tom Justice and Morgan Douglas
- Whoever acts first decides; second reviewer stops once request is no longer pending
- Amy Zamaripas, Rebecca Willems and Patti Schuh form the Secondary group; Joey Hughes is the sole Director
- Amy's own requests go for review instead of Applied Without Review
- Secondary Decision Approver field deleted (recoverable 15 days); delete package kept separate
- New-request notices go to the Director only
- Screen flow finds applicant's Admissions application by record type, not Category; no hard-coded record ID
- System Administrator allowed through Request flow so Joey and Patti are not locked out

**Blockers**
- Joseph's GitHub has no access to gjenkins-glitch/revecast-orchestrate, so PR #15 flow files cannot be read
- Deploy of Glendon's fixes to sandbox awaits Joey's go-ahead, which blocks hand tests
- Items 3 and 4 need production retrieve before they can be fixed

**Next**
- Run production hand tests: direct edit refused, return and resubmit, Secondary self-approval blocked, Joey approval works
- Decide whether to save activation package to a release branch with a PR
- Get Joey's answer on deploying ac3e080 to sandbox
- Pick a way to unblock PR #15 review: grant repo access, push branch to jhugh0406/ORCA, attach flow XML, or review sandbox copy
- Ask Joey Hughes to retrieve production Person Examination flow, Opportunity layout and two Lightning pages
- Decide JLC auto-accept rules (same thresholds or JLC branch, admit vs hold, backlog handling) and obtain ADR-149 sign-off
- Review and merge PR #14 into main

**Checked live on 2026-12-10:** the repository
### Last session — 2026-12-10
| | |
|---|---|
| Type | BUILD |
| Outcome | COMPLETED |
| Branch | `main` |
| Name | Admission Decision Screen Flow V2 |
| Session | `d581e4d6-04a7-4c2c-82f9-92b7f7cb2777` |
**In its own words (excerpt):**
━━ Build status (auto-checked from tool results — deploy = sf CLI exit, not runtime effect) ━━
• Code committed: yes (branch feature/admission-decision-v4)
• Pushed to GitHub: yes
• Validated (sf deploy validate): NOT verified
• Deployed to org: no deploy in this session run — if an earlier run deployed, verify in the target org
Next: open/refresh the PR → review → merge to main → run a Deploy session to ship. This work is NOT live yet.
━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━

The change is live in the sandbox and on PR #2. When a Counselor submits, the Test Optional exam now gets an Examination Date and Source = High School Transcript. If the interview date is left blank, today's date is used.

**What the flow does now**
- **Examination Date** is set to the Interview Date. If that's blank, it uses today's date. The time is saved as midday Central, the same as existing exams, so "Examination Date Only" shows the same day.
- **Source** is set to High School Transcript.
- It works the same way for a new exam and for an exam that's being reused or resubmitted.
- The Interview Date on the Decision Request itself stays blank if the Counselor doesn't enter one. Only the exam gets

_[summary truncated — see the session record for the full text]_
<!-- orchestrate:session-state:end -->
