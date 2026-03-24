# Documentation Management Rules

This directory stores the implementation-facing documentation set for this project.
The active working set is intentionally narrow: only documents that directly guide
implementation, architecture, and current delivery should remain active. Discovery
notes, raw validation captures, superseded requirement packs, and completed execution
records belong under `docs/archive/` after their conclusions have been consolidated.

---

## Core Rules

1. `docs/design/` is the source of truth for current technical design.
2. `docs/plans/` contains only final implementation baselines, approved sequencing
   plans, and current delivery coordination.
3. `docs/decisions/` contains accepted decisions that still constrain implementation.
4. `docs/status/` contains the current execution view and open closure items.
5. `docs/reference/` contains long-lived technical reference material used during
   implementation.
6. `docs/archive/` contains investigation packs, validation records, historical
   requirement baselines, superseded plans, and completed execution logs.
7. All active documentation must be written in English.
8. AI agents must not treat archived or transitional legacy material as the live source
   of truth unless the user explicitly requests historical research.

---

## Active Layout

<!-- [PROJECT CUSTOMIZATION] Update this layout to match your project's documentation structure -->

```text
docs/
├── README.md
├── design/                        # Current design state, stable filenames
├── decisions/                     # Accepted implementation decisions
├── plans/                         # Final implementation plans and sequencing
├── status/                        # Current state tracking, stable filenames
├── reference/                     # Long-lived technical reference material
├── templates/                     # Standard templates for active documentation
└── archive/                       # Historical documents only, flat by month
    └── YYYYMM/
```

---

## Templates

Prefer the templates under `docs/templates/` when creating or rewriting formal
artifacts:

- `RESEARCH_FINDINGS_TEMPLATE.md` for structured findings from topic research and investigations under `docs/plans/`
- `ANALYSIS_DOCUMENT_TEMPLATE.md` for formal analysis artifacts (business, feasibility, gap, impact, competitive, risk, or requirements analysis) under `docs/plans/`
- `REQUIREMENTS_DOCUMENT_TEMPLATE.md` for requirements discovered from research findings or topic input under `docs/plans/`
- `TECHNICAL_SPIKE_TEMPLATE.md` for date-scoped technical uncertainty and evidence-resolution work under `docs/plans/`
- `REQUIREMENT_CLARIFICATION_TEMPLATE.md` for ambiguous scope that must be clarified before design
- `TECHNICAL_DESIGN_TEMPLATE.md` for platform, infrastructure, shared, or cross-service design drafts
- `REFERENCE_DOCUMENT_TEMPLATE.md` for stable reference entry documents under `docs/reference/`
- `SERVICE_DESIGN_TEMPLATE.md` for service-level design documents under `docs/design/`
- `API_CONTRACT_TEMPLATE.md` for endpoint-level request, response, validation, and evidence contracts
- `EVIDENCE_TRACEABILITY_TEMPLATE.md` for evidence reconciliation across reference sources and live design
- `DECISION_RECORD_TEMPLATE.md` for accepted decisions under `docs/decisions/`
- `IMPLEMENTATION_PLAN_TEMPLATE.md` for date-scoped implementation or tranche plans under `docs/plans/`
- `FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md` for implementation slice indexes
- `STAGE_DELIVERY_TASK_LIST_TEMPLATE.md` for phase or tranche task lists
- `TEST_BREAKDOWN_TEMPLATE.md` for standalone test and acceptance planning when a separate document is needed
- `DOC_MAINTENANCE_CHECKLIST.md` for rename, move, archive, and reference-cleanup work

If a template section does not apply, remove it instead of leaving filler text.

---

## Naming Rules

### Stable files

Use stable filenames without date prefixes for:

- `design/**`
- `status/**`
- long-lived reference files under `reference/**`

Examples:

```text
design/overall-design.md
design/user-service.md
status/outstanding-items.md
reference/configuration.md
```

### Time-scoped files

Use a `YYYYMMDD_` prefix for:

- `decisions/**`
- `plans/**`
- files moved into `archive/**`

Examples:

```text
decisions/20250701_api-versioning-policy.md
plans/20250701_implementation-roadmap.md
```

### Archive files

Every archived file must:

- live under `docs/archive/YYYYMM/`
- use a `YYYYMMDD_` prefix
- remain flat within the month folder

Examples:

```text
archive/202507/20250712_feature-analysis.md
archive/202507/20250719_legacy-validation-pack.md
```

---

## Document Categories

### Design

`docs/design/` describes the current platform, service, shared-library, and repository
technical design. Each design document should explain how the system is intended to be
built, wired, and operated.

### Decisions

`docs/decisions/` contains accepted records that freeze implementation constraints,
such as runtime boundaries, platform rules, or documentation policy.

### Plans

`docs/plans/` contains the implementation roadmap, current sequencing baselines, and
other final planning documents that are still required to execute.

### Status

`docs/status/` contains the current operational view, such as open closure items,
approved-but-not-yet-implemented domains, or rollout readiness.

### Reference

`docs/reference/` stores long-lived technical references such as configuration rules,
response schemas, API descriptions, and other material that remains useful throughout
implementation.

---

## Lifecycle

Typical flow for a change:

```text
research -> analysis -> requirements -> design -> plan -> implementation -> status -> archive
```

Rules:

1. Discovery can start from raw source material, but the active working set begins only
   after conclusions are rewritten into implementation documents.
2. Promote stable technical conclusions into `docs/design/` once the design is ready.
3. Keep final sequencing and delivery baselines in `docs/plans/`.
4. Track remaining execution gaps in `docs/status/` or the relevant design document.
5. Move obsolete or purely historical material into `archive/YYYYMM/` when the active
   conclusions have been preserved elsewhere.
6. Do not maintain archive indexes.

---

## Analysis Document Management

Analysis documents formalize structured evaluation of a topic, change, or initiative.
They sit between research findings and requirements in the delivery lifecycle.

### When To Produce An Analysis Document

- Business analysis: evaluating business processes, pain points, and opportunities.
- Feasibility analysis: assessing whether a proposed solution is technically or
  operationally viable.
- Gap analysis: comparing current state to desired state.
- Impact analysis: evaluating the effects of a planned change.
- Competitive analysis: comparing features, architectures, or approaches against
  alternatives.
- Risk analysis: identifying and evaluating risks before committing to a direction.
- Requirements analysis: analyzing raw requirements for feasibility, completeness,
  consistency, and testability.

### Analysis Document Lifecycle

1. Create analysis documents as date-scoped files under `docs/plans/` using
   `YYYYMMDD_analysis-<subject-slug>.md`.
2. Use `docs/templates/ANALYSIS_DOCUMENT_TEMPLATE.md` as the starting structure.
3. Analysis documents remain active under `docs/plans/` while their conclusions still
   inform pending decisions.
4. Once analysis conclusions are fully absorbed into requirements, design, or decision
   documents, archive the analysis document.
5. If an analysis produces a material implementation decision, capture it as a
   separate decision record under `docs/decisions/`.

### Relationship To Other Document Types

- Analysis can consume research findings as input.
- Analysis conclusions can feed directly into requirements discovery or design.
- Analysis does not replace requirements documents — it informs them.

---

## Requirements Document Management

Requirements documents are formal artifacts that define what the system must do.
They require explicit lifecycle management to maintain traceability and prevent
scope drift.

### Requirements Lifecycle

| Status | Meaning |
| --- | --- |
| Draft | Initial definition, not yet reviewed |
| Under Review | Under stakeholder or team review |
| Accepted | Reviewed and approved as the active baseline |
| In Design | Actively being translated into technical design |
| Implemented | All requirements in this document have corresponding implementation |
| Superseded | Replaced by a newer requirements version |
| Retired | No longer relevant to the active product |

Track the current status in the requirements document `Status` field.

### Requirements Change Management

1. Once a requirements document reaches `Accepted` status, it becomes a baseline.
2. Changes to accepted requirements must be documented with:
   - the specific requirements affected
   - the reason for the change
   - the impact on existing design and implementation
3. Material changes to accepted requirements should produce a decision record under
   `docs/decisions/` explaining the change rationale.
4. Minor clarifications that do not change scope can be applied directly with a
   change note in the document.
5. If a requirements document is substantially rewritten, create a new version and
   mark the old one as `Superseded`.

### Requirements Traceability

1. Each functional requirement should include an evidence support reference,
   linking it to the data source, behavior source, or research finding that
   justifies the requirement.
2. When requirements are promoted into design documents, maintain a reference
   back to the originating requirements document.
3. During implementation breakdown, each delivery slice should reference the
   requirements it addresses.
4. During verification, test cases should trace back to specific requirements.

### Requirements Document Placement

- Active requirements documents live under `docs/plans/` as date-scoped files
  using `YYYYMMDD_requirements-<scope-slug>.md`.
- When requirements are accepted and stable, promote their content into the relevant
  `docs/design/` document. The standalone requirements document can remain under
  `docs/plans/` as a traceability baseline or be archived once fully absorbed.
- Superseded or retired requirements documents should be archived under
  `docs/archive/YYYYMM/`.

---

## Archive Policy

Archive policy is intentionally strict:

- archived files are excluded from normal working context
- do not create archive README files or indexes
- do not move archived files back into the active set without explicit user approval

---

## AI Workflow Rules

When working in this repository:

1. Read active documents under `docs/design/`, `docs/decisions/`, `docs/plans/`,
   `docs/status/`, and `docs/reference/` for current work.
2. Ignore `docs/archive/**` unless the user explicitly requests historical research.
3. When technical conclusions become stable, update the relevant file in `docs/design/`
   or `docs/plans/`.
4. When code changes begin, update the affected design document before editing code.
5. When creating analysis outputs, use `ANALYSIS_DOCUMENT_TEMPLATE.md` and place
   results under `docs/plans/`.
6. When requirements reach `Accepted` status, treat the document as a baseline.
   Changes to accepted requirements require explicit documentation of the change
   rationale.
