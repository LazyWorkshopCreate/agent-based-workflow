---
name: "Draft Technical Design"
description: 'Use when drafting or revising platform, infrastructure, shared, or cross-service technical design after scope is clarified. Keywords: technical design, platform design, module boundary.'
argument-hint: 'Target to design, e.g.: backend service update, gateway flow extension, shared auth runtime design'
agent: "agent"
---

Draft or revise one technical design document.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [technical design module](../skills/design-workflow/modules/technical-design.md).
- Read the live baseline first: relevant design files under `docs/design/`, current plans under `docs/plans/`, and status under `docs/status/`.
- For a focused revision to one existing design document, keep the invoking agent as coordinator and delegate the drafting pass to the `Design Delta Drafter` custom agent when that asset is available.
- Use [Design Service](./design-service.prompt.md) instead if the target is exactly one backend service document.
- Pull in sequencing and open-gap constraints from `docs/plans/` and `docs/status/`.
- Use `docs/reference/` as evidence inputs.
- Preserve the section style already used by nearby live documents.
- Make scope, architecture, module boundaries, data and state, tenant and auth handling, dependencies, error semantics, and closure items explicit.
- If the design is still not coding-ready, record the exact missing evidence instead of smoothing over it.

Expected output:

- Use `docs/templates/TECHNICAL_DESIGN_TEMPLATE.md` for platform, infrastructure, shared, or cross-service design.
- Use `docs/templates/SERVICE_DESIGN_TEMPLATE.md` when the target is a backend service document.
- Use `docs/templates/API_CONTRACT_TEMPLATE.md` when the output is really an API-level contract rather than a broader design document.
