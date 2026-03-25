---
name: create-technical-spike
description: 'Use when investigating technical uncertainty before design or implementation. Keywords: technical spike, evidence gap, option comparison.'
argument-hint: 'Question to investigate, e.g.: write transaction boundary, data view scope, subscription persistence'
user-invocable: true
---

# Create Technical Spike

## When to Use

- Need to resolve one technical uncertainty before design or implementation can proceed safely
- Need to compare multiple implementation directions against repository evidence
- Need to reconcile data schema, existing behavior, and current design assumptions

## When Not To Use

- Scope is already stable and the next step is direct implementation slicing
- The task is only document renaming, moving, or archiving

## Procedure

1. Limit the spike to one concrete decision or one blocking uncertainty.
2. Identify the live document that the spike is meant to unblock.
3. Read the active baseline first: `docs/design/`, `docs/plans/`, `docs/decisions/`, and `docs/status/` as relevant to the question.
4. Collect evidence from `docs/reference/` and project source code.
5. Separate confirmed facts, reference-only clues, and unresolved gaps.
6. Compare candidate approaches in terms of repository fit, evidence support, and implementation risk.
7. Recommend one direction and list the exact live documents that should be updated next.
8. After the spike lands, promote stable conclusions into `docs/design/`, `docs/decisions/`, or `docs/status/`; do not leave final decisions trapped in a transient spike note.

## Output Guidance

- Use the repository template at `docs/templates/TECHNICAL_SPIKE_TEMPLATE.md`.
- Active spike notes should normally be date-scoped documents under `docs/plans/` until their conclusions are consolidated.
