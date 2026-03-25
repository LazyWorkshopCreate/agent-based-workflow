---
name: service-delivery-workflow
description: 'Use when advancing service work from evidence into design and implementation readiness. Keywords: service delivery, design closure, implementation readiness.'
argument-hint: 'Service or domain + goal, e.g.: Inventory write closure, Admin query scope, Reporting phase entry'
user-invocable: true
---

# Service Delivery Workflow

## When to Use

- Need to advance one service or domain from reference evidence into active design
- Need to reconcile roadmap scope, service design, and outstanding gaps before coding
- Need a coding-ready service slice rather than a one-off answer

## When Not to Use

- Only a single API contract needs to be defined
- Only documents need to be moved, renamed, or archived
- An already approved slice only needs code execution, verification, and commit completion

## Procedure

1. Identify the target service or domain and the immediate goal: scope consolidation, design expansion, contract closure, or implementation readiness.
2. Read the live baseline first:
   - Relevant design files under `docs/design/`
   - Current plans under `docs/plans/`
   - Active status under `docs/status/outstanding-items.md` when closure items exist
3. Gather evidence from `docs/reference/` and project source code. Use archived docs only when the user explicitly requests historical review or a closure item cannot be resolved without them.
4. Normalize stable conclusions into the live English design set. Do not leave implementation decisions trapped in archived notes or raw evidence collections.
5. If service scope is still too broad, reduce the target to one capability family or one endpoint family that can be made coding-ready.
6. For each endpoint or capability family, make service ownership, request and response shape, validation rules, authorization rules, tenant isolation, error handling, and evidence traceability explicit.
7. If implementation can start, define the next smallest executable slice: affected project, expected DTOs, runtime entry, verification path, and remaining closure items.
8. Hand approved coding slices to `implementation-execution-workflow` when the next step is actual code execution rather than more readiness work.
9. If implementation cannot start safely, record the blocking gaps in the relevant design document or `docs/status/outstanding-items.md`.

## Deliverable Order

1. Evidence summary
2. Service-boundary update
3. Endpoint or capability family closure
4. Implementation slice or explicit gap record
