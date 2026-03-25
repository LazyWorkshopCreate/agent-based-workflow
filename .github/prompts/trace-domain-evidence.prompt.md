---
name: "Trace Evidence"
description: 'Use when mapping evidence for a service, feature, or design decision. Keywords: evidence trace, traceability, data mapping, reference mapping.'
argument-hint: 'Service, feature, or question, e.g.: stock receipt fields, reporting scope, admin workstation evidence'
agent: "agent"
---

Build an evidence map for one service, feature, or document decision.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [trace evidence module](../skills/discovery-workflow/modules/evidence.md).
- Keep the invoking agent as coordinator whenever possible. Delegate first-pass evidence collection to the `Evidence Scout` custom agent when that asset is available, then consolidate the scout output into the final evidence note.
- Start from the relevant live design or plan document under `docs/`.
- Search `docs/reference/` and project source code for concrete evidence. Use `docs/archive/` only if the user explicitly asks for historical research or the active design leaves an unresolved gap.
- Group findings into data evidence, behavior evidence, and current design implications.
- Distinguish confirmed facts, reference-only clues, and unresolved gaps.
- Do not turn historical evidence into live design without rewriting the conclusion into an active English document.

Expected output:

- Produce or update an evidence note using the repository template at `docs/templates/EVIDENCE_TRACEABILITY_TEMPLATE.md`.
- Recommend the exact live document that should be updated next.
