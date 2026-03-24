# Feature Implementation Breakdown Template

## Overview

- Feature or capability family:
- Owning service or module:
- Related design doc:
- Related plan:

## Breakdown Goal

Describe the end state after all slices complete.

## Slice Index

| Slice | Goal | Prerequisites | Target files or projects | Verification action | Pass signal | Done criteria |
| --- | --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |  |

## Commit Policy

- one completed slice per commit
- commit only after the verification action passes and the outcome is reviewable standalone
- record blockers explicitly instead of mixing incomplete slice work into the next commit

## Verification Summary

- unit or component:
- integration:
- end-to-end:
- manual acceptance:

## Standalone Test Breakdown Decision

- standalone test document needed: yes | no
- reason: only create a standalone test breakdown if isolation risk is high, cross-service verification is required, or the scope needs more than ~10 distinct verification scenarios

## Open Items

- 
- 
- 

## Acceptance Criteria

- 
- 
- 
