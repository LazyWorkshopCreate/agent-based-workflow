---
name: "Plan Implementation"
description: 'Use when turning stable design into an implementation slice or phase plan. Keywords: phase plan, implementation slice, coding readiness.'
argument-hint: 'Service or phase, e.g.: phase entry, write slice, query tranche'
agent: "agent"
---

Turn a stable design into a concrete implementation slice or phase plan.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read the relevant service design document under `docs/design/`, current plans under `docs/plans/`, and [outstanding items](../../docs/status/outstanding-items.md).
- Keep the plan scoped to one service, one capability family, or one executable tranche.
- Make prerequisites, affected projects, verification path, and unresolved gaps explicit.
- Keep implementation planning grounded in existing project layout rather than abstract architecture language.
- Do not assume an existing test project or automation harness unless it is already present.
- Use [Break Down Implementation](./breakdown-feature-implementation.prompt.md) after this prompt when the next step is per-slice execution planning rather than tranche definition.

Expected output:

- Create or update a date-scoped plan using the repository template at `docs/templates/IMPLEMENTATION_PLAN_TEMPLATE.md`.
- Make the next coding-ready slice explicit enough that implementation can start without guessing.
