---
name: technical-design-workflow
description: 'Use when drafting or revising technical design after scope is clarified. Keywords: technical design, backend design, platform design, module boundary.'
argument-hint: 'Target to design, e.g.: backend design update, shared auth design, gateway request flow extension'
user-invocable: true
---

# Technical Design Workflow

## When to Use

- Scope is clarified and the next step is a concrete design document
- A platform, infrastructure, shared-runtime, or service document needs to be created or revised
- The main task is document quality and technical closure, not cross-phase orchestration

## Delegation Defaults

- Prefer the [Design Delta Drafter](../../agents/design-delta-drafter.agent.md) subagent when revising exactly one existing design or contract document with a bounded delta.
- If the requested revision still lacks clear evidence provenance, prefer the [Evidence Scout](../../agents/evidence-scout.agent.md) subagent or `trace-evidence-workflow` before drafting.

## Procedure

1. Determine the target design layer: platform, infrastructure, shared runtime, or service-level.
2. Read the live baseline first: relevant design files under `docs/design/` and any existing service or shared design files.
3. Pull in current sequencing and closure constraints from `docs/plans/` and `docs/status/`.
4. Collect supporting evidence from `docs/reference/` and project source code.
5. Design can proceed when the owner service or module, the target outcome, the acceptance signal, and the main in-scope versus out-of-scope boundary are explicit, even if secondary unknowns remain as closure items.
6. If those core inputs are still ambiguous, stop and return to `requirements-clarification-workflow` before drafting.
7. If the same core ambiguity survives a second clarification pass, stop the loop and record it as a blocker in the owning design document or `docs/status/outstanding-items.md` instead of cycling between design and clarification.
8. Compare any material design options and record the recommended approach plus rejected alternatives when the trade-off is non-trivial.
9. When the target is an existing document and the requested work is a focused revision, prefer the [Design Delta Drafter](../../agents/design-delta-drafter.agent.md) subagent for the drafting pass.
10. Choose the right document template and preserve the section style already used by nearby live documents.
11. Make scope, recommended architecture, module boundaries, data and state, auth and tenant handling, error semantics, dependencies, rejected alternatives when material, and open closure items explicit.
12. If the design cannot yet be made coding-ready, record the exact missing evidence instead of smoothing over the gap.

## Output Guidance

- Generic design drafts: `docs/templates/TECHNICAL_DESIGN_TEMPLATE.md`
- Service design docs: `docs/templates/SERVICE_DESIGN_TEMPLATE.md`
- API-level contracts: `docs/templates/API_CONTRACT_TEMPLATE.md`
- Include the recommended approach and rejected alternatives when those trade-offs materially affect implementation, ownership, or verification.
- End by stating one of three outcomes explicitly: `design-ready`, `ready-with-closure-items`, or `blocked`.
