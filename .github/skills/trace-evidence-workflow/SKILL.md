---
name: trace-evidence-workflow
description: 'Use when the main deliverable is an explicit evidence map for a service, feature, or design decision across data, behavior, and current design sources. Keywords: evidence trace, traceability, data mapping, reference mapping.'
argument-hint: 'Service, feature, or question, e.g.: stock receipt fields, reporting scope, admin workstation evidence'
user-invocable: true
---

# Trace Evidence Workflow

## When to Use

- The main output is an evidence map rather than a design or implementation change
- A service, feature, or design decision needs explicit data evidence, behavior evidence, and design implications
- A clarification, spike, service design, or contract is blocked by unclear evidence provenance

## When Not to Use

- Scope is still ambiguous and the primary goal is to settle ownership or acceptance; use `requirements-clarification-workflow` and call this workflow only for the evidence question that is blocking that clarification
- The blocker is technical option selection rather than evidence mapping; use `create-technical-spike`
- The next step is already design drafting or slice execution instead of evidence collection

## Delegation Defaults

- Prefer the [Evidence Scout](../../agents/evidence-scout.agent.md) subagent for the first-pass evidence sweep when the scope is exactly one service, one feature family, or one design question.
- Keep the parent agent responsible for deciding whether the result becomes a standalone evidence note, an inline evidence section, or a blocker record.

## Procedure

1. Identify the question being answered, the parent workflow or document that asked for the evidence, and the target live document that the evidence should unblock.
2. Read the current live baseline first: relevant files under `docs/design/`, `docs/plans/`, `docs/decisions/`, and `docs/status/`.
3. When the scope is tight and the asset is available, delegate the first-pass read-only evidence sweep to the [Evidence Scout](../../agents/evidence-scout.agent.md) subagent before synthesizing the final result.
4. Search `docs/reference/` and project source code for concrete evidence. Use `docs/archive/` only when historical review is explicitly needed or a live gap cannot be resolved otherwise.
5. Classify evidence as data evidence, behavior evidence, current design evidence, or reference-only historical clues.
6. Record what each source confirms, what remains inferred, and what still lacks enough support.
7. Separate confirmed facts from reference-only clues and unresolved gaps.
8. Evidence is sufficient when it either answers the original question directly or narrows the unknowns to explicit closure items or blocker statements.
9. Recommend the exact live document or parent workflow that should be updated next, or record the blocking gap when evidence is still insufficient.

## Output Guidance

- Use `docs/templates/EVIDENCE_TRACEABILITY_TEMPLATE.md` when the evidence map needs to stand alone.
- Keep brief evidence summaries inline in clarification, spike, design, or contract documents when a standalone matrix would be excessive.
- End by stating one of two outcomes explicitly: `question-answered` or `blocked-by-missing-evidence`.
- Do not convert historical evidence directly into active design conclusions without rewriting the conclusion into an active English document.
