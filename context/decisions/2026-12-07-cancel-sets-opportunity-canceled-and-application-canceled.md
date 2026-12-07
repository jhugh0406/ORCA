# ADR-022 — Cancellation: Opportunity Canceled (closed), application Canceled; no new statuses

**Date:** 2026-12-07 · **Status:** Accepted
**Deciders:** Joseph Hughes · **Supersedes:** ADR-021 point 1 only (email and button rules in ADR-021 still stand)

## Decision

When the Director approves Withdraw / Cancel: the Opportunity stage is set to Canceled (a closed stage) and Cancel Date is filled with the approval date. The existing flow Opportunity_Update_Individual_Application_Fields then sets the Individual Application status to Canceled. No new status values are created on Opportunity, Individual Application or Decision Request.

## Why

Joseph Hughes: "Opportunity should be closed and IA should be canceled. Don't create new statuses."

## Done

SUB_Apply_Decision_Request v3 deployed to uozarks--revecast (deploy 0Afh8000000b9FdCAI), removing the step that set applications to Closed. No 'Closed' application status value was ever added and no application holds one.
