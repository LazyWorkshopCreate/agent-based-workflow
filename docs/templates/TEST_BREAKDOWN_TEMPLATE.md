# Test Breakdown Template

Use this template as a standalone artifact only when isolation risk is high, cross-service or gateway verification is required, or the verification matrix is large enough to need independent review. Otherwise, fold verification into the implementation breakdown or stage task list.

## Overview

- Test target:
- Date:
- Related design or plan docs:
- Scope under test:

## Risk Axes

- authorization and visibility:
- validation and error behavior:
- transaction or state-mutation behavior:
- cross-service propagation:
- output correctness:

## Standalone Decision

- why a standalone test breakdown is needed:
- why verification should not stay folded into the delivery breakdown:

## Layered Verification Plan

### Unit Or Component Checks

### Integration Checks

### End-To-End Or Gateway Checks

### Manual Acceptance Checks

## Core Scenario Table

| Scenario | Layer | Setup | Expected result | Acceptance signal |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

## Test Data And Environment Needs

- data prerequisites:
- environment prerequisites:
- mocks or stubs:

## Automation Priority

- automate first:
- manual-only for now:
- deferred checks:

## Acceptance Summary

- must-pass checks:
- acceptable manual follow-up:
- open gaps before sign-off:

## Feedback Into Live Docs

- design updates needed:
- status updates needed:
- remaining blockers:
