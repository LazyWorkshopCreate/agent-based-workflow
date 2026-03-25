---
name: topic-research-workflow
description: 'Use when conducting structured research on a topic, technology, domain, or external system before requirements or design can begin. Keywords: research, investigation, topic research, technology evaluation, domain analysis, findings report.'
argument-hint: 'Topic to research, e.g.: authentication patterns, event-driven architecture, payment gateway options, competitor feature analysis'
user-invocable: true
---

# Topic Research Workflow

## When to Use

- The starting point is a broad topic, technology, domain, or external system rather than a specific feature request
- A structured investigation is needed before requirements can be defined or design can begin
- Multiple options, technologies, or approaches need systematic comparison before committing to a direction
- The team needs a shared understanding of a domain, pattern, or ecosystem before further work

## When Not to Use

- A specific feature request already exists but is ambiguous — use `requirements-clarification-workflow`
- The question is one narrow technical decision with clear candidate options — use `create-technical-spike`
- The main need is mapping existing project evidence — use `trace-evidence-workflow`
- Design scope is already settled and the next step is implementation planning

## Delegation Defaults

- When the research scope includes examining existing project evidence, delegate that portion to the [Evidence Scout](../../agents/evidence-scout.agent.md) subagent rather than mixing evidence mapping into the research narrative.
- Keep the parent skill responsible for synthesizing external and internal findings into the final research document.

## Procedure

1. Define the research question or topic in one clear statement. Agree on the research boundary and expected depth before beginning investigation.
2. Identify what the research is meant to unblock: requirements discovery, design decision, technology selection, or domain understanding.
3. Review existing project context first: read relevant files under `docs/design/`, `docs/plans/`, `docs/decisions/`, `docs/status/`, and `docs/reference/` to understand what is already known.
4. When the research scope includes existing project evidence, delegate a first-pass evidence sweep to the [Evidence Scout](../../agents/evidence-scout.agent.md) subagent.
5. Conduct the investigation systematically:
   - For technology evaluations: capabilities, constraints, maturity, ecosystem, licensing, and integration fit.
   - For domain analysis: key concepts, boundaries, workflows, actors, and data flows.
   - For pattern or architecture research: trade-offs, applicability, prior art, and migration risks.
   - For competitive or market research: feature comparison, gaps, and differentiation opportunities.
6. Separate confirmed findings from assumptions and open questions.
7. When multiple options exist, compare them against explicit evaluation criteria tied to the project context.
8. Produce a structured research findings document using `docs/templates/RESEARCH_FINDINGS_TEMPLATE.md`.
9. End with explicit recommendations and a clear statement of what should happen next: requirements discovery, design, spike, or further research on a narrower topic.
10. After the research findings are accepted, promote stable conclusions into the relevant live documents (`docs/design/`, `docs/decisions/`, `docs/plans/`) and archive the findings note if its conclusions are fully absorbed.

## Output Guidance

- Use `docs/templates/RESEARCH_FINDINGS_TEMPLATE.md` for the research output.
- When the output is a formal analysis (business, feasibility, gap, impact, competitive, or risk analysis), use `docs/templates/ANALYSIS_DOCUMENT_TEMPLATE.md` instead of the research findings template.
- Place research findings as date-scoped documents under `docs/plans/` while they remain active.
- Place analysis documents as date-scoped documents under `docs/plans/` using the pattern `YYYYMMDD_analysis-<subject-slug>.md`.
- End by stating one of three outcomes explicitly: `requirements-ready` (findings support requirements discovery), `design-ready` (findings support direct design work), or `needs-further-research` (narrower follow-up research is required).
- When findings directly support requirements discovery, recommend using `requirements-discovery-workflow` as the next step.
