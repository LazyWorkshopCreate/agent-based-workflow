# Documentation Templates

This directory stores the default templates for formal project artifacts.

Use these templates when creating or rewriting active documentation so naming,
scope, and section order stay consistent with the repository rules in
`docs/README.md`.

## Templates

- `RESEARCH_FINDINGS_TEMPLATE.md` - structured findings from topic research and investigations
- `ANALYSIS_DOCUMENT_TEMPLATE.md` - formal analysis artifacts (business, feasibility, gap, impact, competitive, risk, or requirements analysis)
- `REQUIREMENTS_DOCUMENT_TEMPLATE.md` - requirements discovered from research findings or topic input
- `TECHNICAL_SPIKE_TEMPLATE.md` - time-scoped technical uncertainty and evidence-resolution notes under `docs/plans/`
- `REQUIREMENT_CLARIFICATION_TEMPLATE.md` - dated clarification notes for ambiguous scope before design
- `TECHNICAL_DESIGN_TEMPLATE.md` - generic platform, infrastructure, shared, or cross-service technical design
- `REFERENCE_DOCUMENT_TEMPLATE.md` - stable reference entry documents under `docs/reference/`
- `SERVICE_DESIGN_TEMPLATE.md` - service-level technical design under `docs/design/`
- `API_CONTRACT_TEMPLATE.md` - API-level request, response, validation, and evidence spec
- `EVIDENCE_TRACEABILITY_TEMPLATE.md` - evidence matrix for reference sources, data, and design conclusions
- `DECISION_RECORD_TEMPLATE.md` - accepted implementation decision under `docs/decisions/`
- `IMPLEMENTATION_PLAN_TEMPLATE.md` - date-scoped plan or tranche document under `docs/plans/`
- `FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md` - executable implementation-slice index for one capability family
- `STAGE_DELIVERY_TASK_LIST_TEMPLATE.md` - phase or tranche task list with verification actions
- `TEST_BREAKDOWN_TEMPLATE.md` - standalone layered verification and acceptance planning
- `DOC_MAINTENANCE_CHECKLIST.md` - checklist for rename, move, archive, and reference cleanup work

## Usage Rules

1. Keep active docs in English.
2. Use stable filenames in `design`, `status`, and `reference`.
3. Use `YYYYMMDD_` prefixes in `decisions`, `plans`, and `archive`.
4. Prefer updating an existing live document over creating a parallel duplicate.
5. If a template section does not apply, remove it instead of leaving filler text.
6. If evidence is missing, add an open-gap section instead of inventing conclusions.
7. For templates that use delivery slices or staged execution, define explicit commit boundaries and default to one completed slice per commit.
8. Use `SERVICE_DESIGN_TEMPLATE.md` as the default container for API contracts inside one service. Use `API_CONTRACT_TEMPLATE.md` as a standalone artifact only when an endpoint needs independent review, ownership, or lifecycle.
9. Use `IMPLEMENTATION_PLAN_TEMPLATE.md` for tranche or phase intent, `FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md` for slice-level execution planning, and `STAGE_DELIVERY_TASK_LIST_TEMPLATE.md` when multi-stage execution needs explicit gates.
10. Use `TEST_BREAKDOWN_TEMPLATE.md` as a standalone artifact only when isolation risk is high, cross-service verification is required, or the verification matrix is large. Otherwise, keep verification inside the implementation breakdown or stage task list.
11. Use `EVIDENCE_TRACEABILITY_TEMPLATE.md` when the evidence map itself is the deliverable. Otherwise, keep a shorter evidence section inline.
12. Use `ANALYSIS_DOCUMENT_TEMPLATE.md` for formal analysis outputs (business, feasibility, gap, impact, competitive, risk). Remove sections that do not apply to the specific analysis type.
