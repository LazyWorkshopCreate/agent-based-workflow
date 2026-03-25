---
name: api-contract-workflow
description: 'Use when drafting or revising an API endpoint or service contract. Triggers: API design, endpoint contract, validation, error code.'
argument-hint: 'Service + endpoint, e.g.: Inventory get_stock_data, Sales settlement write contract'
user-invocable: true
---

# API Contract Workflow

## When to Use

- Need to design or revise one API endpoint, service contract, or write workflow surface
- Need to make a service design coding-ready at the endpoint level
- Need to reconcile data schema, existing behavior, and response shape

## Delegation Defaults

- Prefer the [Design Delta Drafter](../../agents/design-delta-drafter.agent.md) subagent when revising exactly one existing design document or standalone contract spec with a bounded delta.
- If evidence provenance is still unclear for the contract, prefer the [Evidence Scout](../../agents/evidence-scout.agent.md) subagent or `trace-evidence-workflow` before drafting.

## Procedure

1. Confirm the owning service and the business purpose of the endpoint.
2. Read the relevant service design document, active plans, and status documents.
3. Collect evidence from `docs/reference/` and project source code. A contract is not ready until both data evidence and behavior evidence are identified.
4. When the target is an existing document and the requested work is a focused contract revision, prefer the [Design Delta Drafter](../../agents/design-delta-drafter.agent.md) subagent for the drafting pass.
5. Update the relevant service design document by default. Use the repository template at `docs/templates/API_CONTRACT_TEMPLATE.md` as a standalone document only when the endpoint is large enough to need independent review, ownership, or lifecycle.
6. Make the following explicit: endpoint name, owner service, request schema, filter or sort or pagination semantics, response schema, tenant scope, authorization rules, audit expectations, validation rules, idempotency or transactional semantics for writes, and error codes.
7. Trace each request field and response field to a source. If a field is inferred, label it clearly and record the remaining closure work.
8. Update the relevant design file or a dedicated spec document, and add unresolved gaps to `docs/status/outstanding-items.md` when they block implementation.

## Output Standard

- The endpoint can be implemented without guessing request shape, response shape, validation behavior, or ownership.
- Missing evidence is recorded as a closure item, not hidden in prose.
