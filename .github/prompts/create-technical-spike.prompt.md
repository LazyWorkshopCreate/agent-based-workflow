---
name: "Research Spike"
description: 'Use when producing a one-shot spike note for technical uncertainty or an evidence gap. Keywords: technical spike, evidence gap, option comparison.'
argument-hint: 'Question to investigate, e.g.: write transaction boundary, data view parity scope, subscription persistence'
agent: "agent"
---

Investigate one technical uncertainty or evidence gap.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [technical spike module](../skills/discovery-workflow/modules/spike.md).
- Read the live baseline that the spike is meant to unblock from `docs/design/`, `docs/plans/`, `docs/decisions/`, and `docs/status/`.
- Collect evidence from `docs/reference/` and project source code.
- Separate confirmed facts, reference-only clues, open gaps, and candidate options.
- Compare options by repository fit, evidence support, implementation risk, and closure impact.
- Do not treat a spike note as the final source of truth; recommend the exact live documents that should absorb the conclusion next.
- Keep the output in English.

Expected output:

- Produce or update a spike note using the repository template at `docs/templates/TECHNICAL_SPIKE_TEMPLATE.md`.
- End with a concrete recommendation and the follow-up document updates required to unblock the next step.
