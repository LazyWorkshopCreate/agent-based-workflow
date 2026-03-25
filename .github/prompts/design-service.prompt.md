---
name: "Design Service"
description: 'Use when drafting or revising exactly one backend service design. Keywords: service design, backend design, service boundary.'
argument-hint: 'Service and goal, e.g.: Inventory write closure, Alerts query design, Media initial service doc'
agent: "agent"
---

Design or revise one backend service design document.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [service delivery module](../skills/design-workflow/modules/service-delivery.md).
- Read the relevant design files under `docs/design/`, relevant plans under `docs/plans/`, and [outstanding items](../../docs/status/outstanding-items.md) when relevant.
- For a focused revision to one existing service design file, keep the invoking agent as coordinator and delegate the drafting pass to the `Design Delta Drafter` custom agent when that asset is available.
- Use [Draft Technical Design](./draft-technical-design.prompt.md) instead if the target is platform, infrastructure, shared runtime, or a cross-service concern rather than one backend service.
- Ground the design in verified evidence from `docs/reference/` and project source code.
- Keep the active document in English.
- Preserve the current service-document section style already used in the repository.
- If evidence is missing, add closure items instead of inventing behavior.

Expected output:

- Update the existing service design file, or draft a new one using the repository template at `docs/templates/SERVICE_DESIGN_TEMPLATE.md`.
- Call out the exact source files or evidence families that justify the boundary.
