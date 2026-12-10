# ADR-141 — Reset the admission decision branch to the zip replay only

**Date:** 2026-12-10 · **Status:** Accepted
**Deciders:** Glendon Jenkins · **Supersedes:** Add the sandbox-only admission decision parts to the feature branch (2026-12-10-add-sandbox-only-parts-to-admission-decision-branch.md)

## Context

Branch feature/admission-decision-v4 held commits beyond the zip replay: sandbox-only parts, fixes 1 to 3 and project-memory syncs. The person asked for any changes not recreated from the zip to be reverted.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Revert commits** | Keeps history; fixes can be brought back later; normal push and PR #14 updates | Leaves the extra changes in the branch history |
| **B — Reset and force-push** | Removes the extra commits from the branch entirely | Rewrites the PR's history and always includes memory syncs |
| **C — Delete the branch and recreate it from the zip replay** | Branch holds only the 15 zip commits, ending at c6f3727; matches the person's request to start over | Deletes commits 602b371, ac3e080 and the 3 memory syncs from any branch in the repo; closes PR #14; irreversible |

## Decision

Delete feature/admission-decision-v4 (head 25e86ff) in gjenkins-glitch/revecast-orchestrate, recreate it at c6f3727 with only the 15 zip-replay commits, and open a new PR (#15) into main to replace PR #14. Both the code changes and the memory syncs are removed.

## Why

The person chose to start over, delete the branch and recreate it, and to revert both code and memory syncs, and confirmed the irreversible action.

## Consequences

**Accepted costs:**
- Commits 602b371 (sandbox-only parts) and ac3e080 (fixes 1 to 3) are no longer on any branch in the repo
- The 3 project-memory sync commits are removed
- PR #14 is closed
- The branch will fail to deploy to production because it still references the exam Opportunity field and the Admission Director group, which do not exist there
- Fixes 1 to 3 are open again

**What this forecloses:**
- Reverting 602b371 or ac3e080 by commit later, since they are gone from the branch

**Revisit if:**
The sandbox-only parts or fixes 1 to 3 need to be restored, or the branch must deploy to production

---

_Recorded automatically by Orchestrate when turn 10 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"73148073-ffb0-4d04-bff7-95af4488c76a","turn":10,"from":"answer"} -->
