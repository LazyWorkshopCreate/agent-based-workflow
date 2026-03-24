# API Contract Template

Use this template as a standalone artifact only when an endpoint needs independent review, ownership, or lifecycle. For most service work, keep API contracts inline in the owning service design.

## API Summary

- Endpoint name:
- Owning service:
- Capability family:
- Status: Proposed | Approved | Coding-ready

## Purpose

Explain what the endpoint does and why it belongs to the owning service.

## Invocation Contract

### Request

| Field | Type | Required | Source | Notes |
| --- | --- | --- | --- | --- |
|  |  |  |  |  |

### Response

| Field | Type | Source | Notes |
| --- | --- | --- | --- |
|  |  |  |  |

## Filters, Sorting, And Pagination

- Supported filters:
- Sort order:
- Pagination behavior:

## Authorization And Scope

- Authorization requirement:
- Data-visibility rules:
- Audit requirement:

## Validation Rules

- 
- 
- 

## Error Behavior

| Code | When returned | Notes |
| --- | --- | --- |
|  |  |  |

## Data Sources

- Tables, views, or procedures:
- Long-lived reference docs:
- Related design docs:

## Behavior Evidence

- Reference evidence:
- Captured behavior:
- Accepted decisions or design constraints:

## Write Semantics

- Transaction boundary:
- Idempotency strategy:
- State-transition rules:
- Rollback or retry expectations:

## Test Expectations

- Success-path verification:
- Authorization failure verification:
- Validation failure verification:

## Open Closure Items

- 
- 
- 

## Target Files

- service design file:
- implementation project or projects:
- status or tracking document:
