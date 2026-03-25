---
name: "Design API Contract"
description: 'Use when drafting or revising one API endpoint or service contract. Keywords: API design, endpoint contract, DTO, validation, error code.'
argument-hint: 'Service + endpoint, e.g.: Inventory get_stock_data, Sales settlement write contract'
agent: "agent"
---

Design or revise one API endpoint or service contract.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [api contract module](../skills/design-workflow/modules/api-contract.md).
- Read the target service design file under `docs/design/` and relevant plan or status documents.
- For a focused revision to one existing design file or standalone contract spec, keep the invoking agent as coordinator and delegate the drafting pass to the `Design Delta Drafter` custom agent when that asset is available.
- Collect evidence from `docs/reference/` and project source code before fixing the request or response shape.
- Define owner service, purpose, request schema, response schema, validation rules, authorization rules, tenant scope, error behavior, and verification expectations.
- For write workflows, make transaction boundaries, idempotency, audit, and state-transition rules explicit.
- If evidence is incomplete, record open closure items instead of filling the gap with guesses.

Expected output:

- Update the relevant service design by default. Draft a standalone spec using `docs/templates/API_CONTRACT_TEMPLATE.md` only when the endpoint is complex enough to need independent review, ownership, or lifecycle.
- Include a short evidence section that maps the contract to data and reference sources.
