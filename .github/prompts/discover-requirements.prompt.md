---
name: "Discover Requirements"
description: 'Use when discovering and defining requirements from research findings, a topic description, or stakeholder input before design can begin. Keywords: requirements discovery, requirements elicitation, requirements document, feature definition. Entry condition: requirements do not yet exist.'
argument-hint: 'Source for requirements, e.g.: authentication research findings, reporting module topic, user onboarding workflow'
agent: "agent"
---

Discover and define requirements from research findings, a topic description, or stakeholder input.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [requirements discovery module](../skills/discovery-workflow/modules/requirements.md).
- Read the input source (research findings, topic description, or stakeholder input).
- Review existing project context under `docs/design/`, `docs/plans/`, `docs/decisions/`, `docs/status/`, and `docs/reference/`.
- Identify actors, systems, and boundaries.
- Extract functional requirements organized by capability or user story.
- Extract non-functional requirements covering performance, security, scalability, and operations.
- Define acceptance criteria for each requirement or capability group.
- Identify dependencies and ownership boundaries.
- Separate confirmed requirements from assumptions and items needing validation.
- When evidence gaps block requirements definition, use `trace-evidence-workflow` to fill the gap rather than guessing.
- Keep the output in English.

Expected output:

- Produce a requirements document using the repository template at `docs/templates/REQUIREMENTS_DOCUMENT_TEMPLATE.md`.
- Place the output as a date-scoped document under `docs/plans/` using the pattern `YYYYMMDD_requirements-<scope-slug>.md`.
- End with explicit next-step guidance and one of three outcomes: `ready-for-design`, `needs-clarification`, or `needs-research`.
