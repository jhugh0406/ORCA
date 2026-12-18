# ADR-009 — Cancel requests are stored on the Decision Request object

**Date:** 2026-12-15 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-008 (storage choice only; Application Decision is still not used)

## Decision

Cancel requests are stored as Decision Request (`Decision_Request__c`) records, not as new Opportunity fields.

## Verified this session (read-only queries on uozarks--revecast, 2026-12-15)

- `Decision_Request__c` exists (EntityDefinition query), with 23 fields including Opportunity, Requested By, Requested Outcome (picklist), Status (picklist), Rationale, Reviewed By, Reviewer Comments, Counselor Comments, Decision Date, Applied Without Review, and lookups to Application Decision and Individual Application.
- It holds 23 records: Approved 20, Rejected 2, Pending Director Review 1. Requested Outcome values seen in data: Admit, Deny, Hold. No Cancel record exists yet.

## Correction

Earlier this session two replies said the Decision Request object did not exist. That was wrong: the earlier name search missed it. The ADR-008 comparison was made on that false premise, so it is superseded.

## Consequences

- Full request history per Opportunity is kept.
- Requested Outcome needs a Cancel value; Unconfirmed: whether the picklist already has one (the picklist values were not read, only values present in data).
- No field exists for the stage held before the cancel (Prior Stage); one is needed for reinstate. Unconfirmed: whether another field already serves this.
- The Application Decision lookup must stay empty for Cancel (ADR-003).
- Existing flows that read Decision Request must be checked so Cancel records do not trigger Admit/Hold/Deny logic. Not yet checked.
