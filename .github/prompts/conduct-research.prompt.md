---
name: "Conduct Research"
description: 'Use when conducting structured research on a topic, technology, domain, or external system and producing a research findings document. Keywords: research, investigation, topic research, technology evaluation, domain analysis, findings report.'
argument-hint: 'Topic to research, e.g.: authentication patterns, event-driven architecture, payment gateway options, competitor feature analysis'
agent: "agent"
---

Conduct structured research on a topic, technology, domain, or external system and produce a research findings document.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [topic research module](../skills/discovery-workflow/modules/research.md).
- Define the research boundary and expected depth before beginning investigation.
- Review existing project context under `docs/design/`, `docs/plans/`, `docs/decisions/`, `docs/status/`, and `docs/reference/`.
- When the research scope includes existing project evidence, delegate a first-pass evidence sweep to the `Evidence Scout` custom agent when that asset is available.
- Investigate the topic systematically, covering key concepts, options, trade-offs, and project fit.
- Separate confirmed findings from assumptions and open questions.
- When multiple options exist, compare them against explicit evaluation criteria tied to the project context.
- When the output is a formal analysis (business, feasibility, gap, impact, competitive, or risk), use `docs/templates/ANALYSIS_DOCUMENT_TEMPLATE.md` instead of the research findings template.
- Keep the output in English.

Expected output:

- Produce a research findings document using the repository template at `docs/templates/RESEARCH_FINDINGS_TEMPLATE.md`, or an analysis document using `docs/templates/ANALYSIS_DOCUMENT_TEMPLATE.md` when the output is a formal analysis.
- Place the output as a date-scoped document under `docs/plans/` using the pattern `YYYYMMDD_research-<topic-slug>.md`.
- End with explicit recommendations, next-step guidance, and one of three outcomes: `requirements-ready`, `design-ready`, or `needs-further-research`.
