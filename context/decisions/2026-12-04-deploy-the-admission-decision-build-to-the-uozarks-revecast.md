# ADR-019 — Deploy the admission decision build to the uozarks--revecast sandbox

**Date:** 2026-12-04 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** none

## Context

A validated build from branch feature/admission-decision-request was ready, and deploying changes the sandbox org.

## Options considered

| Option | For | Against |
|---|---|---|
| **A — Yes, deploy** | Puts the build in the sandbox so it can be verified and hand-tested. | Changes the sandbox org and grants profile access to the new object. |
| **B — Don't deploy** | Leaves the org unchanged. | Nothing can be tested in the sandbox. |

## Decision

Deploy the validated build from branch feature/admission-decision-request (commit 2a59f68) to the uozarks--revecast sandbox.

## Why

Joseph Hughes chose to deploy after the validation check passed.

## Consequences

**Accepted costs:**
- Access to the new object was also granted to uOzarks System Administrator, Integration Administrator and four integration-user profiles, which was not in the build.
- The 12 test cases in the documentation are still to be run by hand.

**What this forecloses:**
- None recorded.

**Revisit if:**
The sandbox deploy causes problems or the profile access granted beyond the build is unwanted.

---

_Recorded automatically by Orchestrate when turn 9 finished, from the person’s answers to Orchestrate’s questions. Edit it freely: Orchestrate never rewrites a record a person has edited._
<!-- orchestrate:decision-capture {"session":"030bb5b3-df0c-4d71-a5d0-6e11eabe5c36","turn":9,"from":"answer"} -->
