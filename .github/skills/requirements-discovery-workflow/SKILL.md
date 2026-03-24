---
name: requirements-discovery-workflow
description: 'Use when discovering and defining requirements from research findings, a topic description, or stakeholder input before design can begin. Keywords: requirements discovery, requirements elicitation, requirements document, feature definition, use case analysis.'
argument-hint: 'Source for requirements, e.g.: authentication research findings, reporting module topic, user onboarding workflow'
user-invocable: true
---

# Requirements Discovery Workflow

## When to Use

- Research findings exist and the next step is defining concrete requirements
- A topic or theme needs to be converted into actionable functional and non-functional requirements
- Stakeholder input needs to be structured into a formal requirements document
- The team needs to go from "what we learned" to "what we need to build"

## When Not to Use

- Requirements already exist but are ambiguous — use `requirements-clarification-workflow`
- The starting point is a broad topic that needs investigation first — use `topic-research-workflow`
- Design scope is already settled and the next step is technical design

## Relationship to Other Workflows

- **Upstream**: `topic-research-workflow` produces research findings that feed into this workflow
- **Downstream**: This workflow produces requirements documents that feed into `requirements-clarification-workflow` (if ambiguity remains) or directly into `technical-design-workflow` / `service-delivery-workflow`
- **Evidence support**: When evidence gaps block requirements definition, use `trace-evidence-workflow` to fill the gap, then return here

## Procedure

1. Identify the input source: research findings document, topic description, stakeholder input, or a combination.
2. Read the input sources thoroughly. If a research findings document exists under `docs/plans/`, start there.
3. Read the relevant project context: `docs/design/`, `docs/plans/`, `docs/decisions/`, `docs/status/`, and `docs/reference/`.
4. Identify the actors, systems, and boundaries involved.
5. Extract functional requirements: what the system must do, organized by capability or user story.
6. Extract non-functional requirements: performance, security, scalability, reliability, compliance, and operational constraints.
7. Define acceptance criteria for each functional requirement or capability group.
8. Identify dependencies on existing systems, services, or infrastructure.
9. Separate confirmed requirements from assumptions and items needing stakeholder validation.
10. When requirements span multiple services or modules, identify ownership boundaries explicitly.
11. Assess whether each requirement has sufficient evidence support. For requirements with weak evidence, record them as needing validation rather than treating them as confirmed.
12. Produce a structured requirements document using `docs/templates/REQUIREMENTS_DOCUMENT_TEMPLATE.md`.
13. End with explicit next-step guidance: which requirements are ready for design, which need clarification, and which need further research or stakeholder input.

## Output Guidance

- Use `docs/templates/REQUIREMENTS_DOCUMENT_TEMPLATE.md` for the requirements output.
- Place requirements documents as date-scoped files under `docs/plans/` using the pattern `YYYYMMDD_requirements-<scope-slug>.md`.
- Set the initial document status to `Draft`. Follow the requirements lifecycle rules in `docs/README.md` for subsequent status transitions.
- End by stating one of three outcomes explicitly: `ready-for-design` (requirements are concrete enough for technical design), `needs-clarification` (some requirements are ambiguous — use `requirements-clarification-workflow`), or `needs-research` (evidence gaps require further investigation — use `topic-research-workflow` or `trace-evidence-workflow`).
- When requirements are accepted and stable, promote them into `docs/design/` as part of the relevant design document. Archive the standalone requirements document once its content is fully absorbed.
