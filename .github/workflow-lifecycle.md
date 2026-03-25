# Workflow Lifecycle Reference

Full stage-by-stage delivery lifecycle detail. This file is referenced by
`.github/copilot-instructions.md` and loaded on demand rather than included
in every conversation context.

---
## Delivery Lifecycle

Work in this repository follows a staged lifecycle. Most stages have a primary skill and one or more prompts as quick entry points; some stages (Plan Delivery, Review) use prompts alone when the task is narrow enough. Do not skip stages unless evidence and scope are already explicit.

Decision records (`DECISION_RECORD_TEMPLATE.md`) can be produced at any stage when a material implementation decision is made. Place accepted decisions under `docs/decisions/`.

### Stage 1 — Research

**Trigger:** The starting point is a broad topic, technology, domain, or external system rather than a specific feature request. Structured investigation is needed before requirements can be defined.

- **Skill:** `discovery-workflow` (module: `research`)
- **Prompt:** `Conduct Research` (`conduct-research.prompt.md`)
- **Templates:** `RESEARCH_FINDINGS_TEMPLATE.md`, `ANALYSIS_DOCUMENT_TEMPLATE.md`
- **Subagent:** `Evidence Scout` — use when research scope includes examining existing project evidence.
- **Outcome:** Research findings document or analysis document with confirmed facts, options comparison, recommendations, and next-step guidance.
- If the topic is narrow enough to be a single technical decision, use Stage 5 (Technical Spike) instead.
- When the output is a formal analysis (business, feasibility, gap, impact, competitive, or risk analysis), use `ANALYSIS_DOCUMENT_TEMPLATE.md` instead of `RESEARCH_FINDINGS_TEMPLATE.md`.

### Stage 2 — Discover Requirements

**Trigger:** Research findings or a topic description need to be converted into concrete, actionable requirements before design can begin.

- **Skill:** `discovery-workflow` (module: `requirements`)
- **Prompt:** `Discover Requirements` (`discover-requirements.prompt.md`)
- **Template:** `REQUIREMENTS_DOCUMENT_TEMPLATE.md`
- **Outcome:** Requirements document with functional requirements, non-functional requirements, acceptance criteria, and ownership boundaries.
- If requirements are already stated but ambiguous, skip to Stage 3 (Clarify Scope).
- If evidence gaps block requirements definition, use Stage 4 (Gather Evidence) first then return here.

### Stage 3 — Clarify Scope

**Trigger:** Request describes a capability but scope, ownership, or acceptance is ambiguous.

- **Skill:** `discovery-workflow` (module: `clarification`)
- **Prompt:** `Clarify Scope` (`clarify-requirement-scope.prompt.md`)
- **Template:** `REQUIREMENT_CLARIFICATION_TEMPLATE.md`
- **Outcome:** Explicit scope boundary, owning service, acceptance signals, or a `blocked` record.
- If evidence provenance is the blocker, use Stage 4 first then return here.

### Stage 4 — Gather Evidence

**Trigger:** A service, feature, or design decision needs an explicit evidence map before design can proceed.

- **Skill:** `discovery-workflow` (module: `evidence`)
- **Prompt:** `Trace Evidence` (`trace-domain-evidence.prompt.md`)
- **Template:** `EVIDENCE_TRACEABILITY_TEMPLATE.md`
- **Subagent:** `Evidence Scout` — use for the first-pass read-only evidence sweep when scope is exactly one service, feature family, or design question.
- **Outcome:** Evidence matrix separating data evidence, behavior evidence, and design evidence from inferred references and unresolved gaps.

### Stage 5 — Resolve Technical Uncertainty

**Trigger:** A technical option or feasibility question blocks design or implementation.

- **Skill:** `discovery-workflow` (module: `spike`)
- **Prompt:** `Research Spike` (`create-technical-spike.prompt.md`)
- **Template:** `TECHNICAL_SPIKE_TEMPLATE.md`
- **Outcome:** Spike note with options, evidence comparison, recommendation, and follow-up.

### Stage 6 — Design

**Trigger:** Requirements are defined, scope is clarified, and the next step is a concrete design document.

- **Skill:** `design-workflow` (module: `technical-design`) — platform, infrastructure, shared, or cross-service design
- **Skill:** `design-workflow` (module: `service-delivery`) — advancing one service from evidence into design closure and coding readiness
- **Skill:** `design-workflow` (module: `api-contract`) — one API endpoint or service contract
- **Prompts:**
  - `Draft Technical Design` (`draft-technical-design.prompt.md`) — platform, infrastructure, shared, or cross-service design
  - `Design Service` (`design-service.prompt.md`) — exactly one backend service
  - `Design API Contract` (`design-api-contract.prompt.md`) — one API endpoint or contract
- **Templates:** `TECHNICAL_DESIGN_TEMPLATE.md`, `SERVICE_DESIGN_TEMPLATE.md`, `API_CONTRACT_TEMPLATE.md`
- **Subagents:**
  - `Design Delta Drafter` — focused revision to exactly one existing design or contract document.
  - `Evidence Scout` — supporting evidence collection when provenance is still incomplete.
- **Outcome:** Coding-ready design or API contract with explicit closure items, or a `blocked` record.

### Stage 7 — Plan Delivery

**Trigger:** Design is stable, work needs phase or tranche planning.

- **Prompt:** `Plan Implementation` (`plan-service-implementation.prompt.md`)
- **Template:** `IMPLEMENTATION_PLAN_TEMPLATE.md`
- **Outcome:** Sequenced implementation baseline at tranche or phase level.

### Stage 8 — Break Down Into Slices

**Trigger:** Plan exists, work needs executable delivery slices.

- **Skill:** `planning-workflow` (module: `feature-breakdown`)
- **Prompt:** `Break Down Implementation` (`breakdown-feature-implementation.prompt.md`)
- **Templates:** `FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md`, `STAGE_DELIVERY_TASK_LIST_TEMPLATE.md`
- **Outcome:** Slice index with prerequisites, verification actions, pass signals, and done criteria.

### Stage 9 — Plan Verification (When Needed)

**Trigger:** Verification risk is high — tenant isolation, cross-service flows, or 10+ distinct scenarios.

- **Skill:** `planning-workflow` (module: `test-breakdown`)
- **Prompt:** `Break Down Verification` (`breakdown-test-and-acceptance.prompt.md`)
- **Template:** `TEST_BREAKDOWN_TEMPLATE.md`
- **Outcome:** Layered verification checklist. By default, keep verification inside the implementation breakdown; split into a standalone test plan only when the trigger conditions above are met.

### Stage 10 — Execute

**Trigger:** Approved slices or a full approved plan are ready to code.

- **Skill:** `execution-workflow` (module: `implementation`)
- **Prompts:**
  - `Run Slice` (`run-slice.prompt.md`) — exactly one approved delivery slice
  - `Run Plan` (`run-plan.prompt.md`) — full approved multi-slice plan with worktree setup, per-slice logging, and merge-back
- **Subagents:**
  - `Slice Boundary Auditor` — pre-execution readiness check when boundaries or verification gates are unclear.
  - `Delivery Slice Executor` — the implementation pass for one approved slice (plan mode delegates each slice here).
  - `Verification Gate Runner` — separate bounded verification or final acceptance pass.
- **Execution rules:**
  - One active slice at a time. One completed slice per commit.
  - Prefer worktree-first execution for full-plan runs — use `execution-workflow` (module: `worktrees`).
  - If verification fails, switch to `execution-workflow` (module: `debugging`) before making more changes.
  - If a slice changes code behavior and a practical harness exists, prefer `execution-workflow` (module: `tdd`) inside the slice.
  - For plan-level or tranche-level acceptance, use `execution-workflow` (module: `e2e-acceptance`) or the `Run E2E Acceptance` prompt.

### Stage 11 — Review

**Trigger:** Work is ready for review or review feedback has arrived.

- **Prompts:**
  - `Request Code Review` (`request-code-review.prompt.md`) — prepare a concise review packet.
  - `Process Review Feedback` (`process-code-review-feedback.prompt.md`) — classify and triage review comments before editing.
- **Outcome:** Review summary with verification evidence, or feedback ledger with accept/push-back decisions.

### Stage 12 — Document Maintenance

**Trigger:** Documents need rename, move, archive, or cleanup after delivery.

- **Skill:** `document-lifecycle-workflow`
- **Prompt:** `Maintain Docs` (`maintain-docs.prompt.md`)
- **Template:** `DOC_MAINTENANCE_CHECKLIST.md`
- **Subagent:** `Document Ref Cleanup Executor` — update README entries, indexes, and stale references after one lifecycle action.

---

## Cross-Cutting Engineering Capabilities

These capabilities layer on top of any primary stage when their trigger conditions appear.

### Systematic Debugging

- **Skill:** `execution-workflow` (module: `debugging`)
- **Trigger:** Test, build, probe, or runtime path fails and root cause is unknown.
- **Method:** Reproduce → narrow the failing boundary → collect evidence at that boundary → form one hypothesis → test with smallest change → confirm root cause → fix → verify.

### Test-Driven Development

- **Skill:** `execution-workflow` (module: `tdd`)
- **Trigger:** A code-focused feature or bugfix changes behavior and a practical automated harness exists.
- **Method:** Write narrowest failing test → confirm it fails for the right reason → implement smallest code change → rerun → refactor only after green.

### Parallel Agent Dispatch

- **Skill:** `execution-workflow` (module: `parallel-agents`)
- **Trigger:** 2+ independent tasks that do not share files, branch state, or ordered slice dependencies.
- **Rule:** Do not parallelize ordered slice execution inside one plan. Only parallelize independent support work.

### Isolated Workspace Setup

- **Skill:** `execution-workflow` (module: `worktrees`)
- **Trigger:** A slice or plan should run without disturbing the current workspace state.
- **Convention:** Prefer sibling worktree at `<repo-parent>/.worktrees/<plan-id>`. Use this skill before improvising path conventions.

### E2E Testing and Acceptance

- **Skill:** `execution-workflow` (module: `e2e-acceptance`)
- **Prompt:** `Run E2E Acceptance` (`run-e2e-acceptance.prompt.md`)
- **Trigger:** Full E2E, integration, or acceptance test suites need to be run with automated failure triage and acceptance gating.
- **Method:** Discover test infrastructure → validate environment → execute test suites in layer order → analyze and triage failures → auto-remediate fixable issues → produce acceptance decision.
- **Subagents:**
  - `E2E Acceptance Runner` — use as the primary worker to execute the full acceptance pipeline (infrastructure discovery, environment validation, multi-layer execution, failure triage, auto-remediation, and acceptance decision).
  - `Verification Gate Runner` — delegated by E2E Acceptance Runner for individual layer execution when timeout-safe bounded execution is needed.

---

## Visual Asset Generation

These skills produce visual assets (diagrams and images) for documentation, articles, and presentations.

### Mermaid Diagram Rendering

- **Skill:** `generate-mermaid-flowchart`
- **Trigger:** A document, article, or presentation needs a flowchart, sequence diagram, class diagram, or other Mermaid-supported diagram rendered as a standalone PNG or SVG image.
- **Method:** Write Mermaid syntax to `.mmd` file → render via local `mmdc` CLI → insert image reference into target document.
- **Prerequisite:** `@mermaid-js/mermaid-cli` installed (`npm install -g @mermaid-js/mermaid-cli`).
- **Note:** If the target platform natively renders Mermaid (e.g., GitHub markdown), prefer inline Mermaid code blocks instead.

### AI Image Generation

- **Skill:** `generate-ai-image`
- **Trigger:** A document or article needs a polished cover image, illustration, or visual that goes beyond what technical diagrams can produce.
- **Method:** The calling agent crafts the complete image generation prompt, then calls the generation script to produce the final image. Optional LLM prompt optimization is available via `-OptimizePrompt` / `--optimize-prompt` when explicitly requested.
- **Prerequisite:** `.env` file at repository root with `openrouter_url` and `openrouter_key`.
- **Styles:** `cover` (landscape 1792×1024 for WeChat article covers) or `illustration` (square 1024×1024 for inline images).

---

## Subagent Reference

All agents under `.github/agents/` are parent-coordinated. They are never direct user-facing starting points.

| Agent | Delegated By | Role |
| --- | --- | --- |
| `Evidence Scout` | `discovery-workflow` (`evidence.md`), design skills | Read-only evidence sweep for one service, feature, or design question |
| `Design Delta Drafter` | `design-workflow` (`technical-design.md`) | Focused revision to exactly one existing design or contract document |
| `Slice Boundary Auditor` | `execution-workflow` (`implementation.md`) | Audit one slice for missing prerequisites, scope creep, or verification gaps before execution |
| `Delivery Slice Executor` | `execution-workflow` (`implementation.md`) | Execute one approved slice: implement, verify, log, and commit |
| `Verification Gate Runner` | `execution-workflow` (`implementation.md`) | Run the narrowest bounded verification chain without editing code |
| `E2E Acceptance Runner` | `execution-workflow` (`e2e-acceptance`) | Run full acceptance pipeline: infrastructure discovery, multi-layer test execution, failure triage, auto-remediation, and acceptance decision |
| `Document Ref Cleanup Executor` | `document-lifecycle-workflow` | Update stale references after a rename, move, or archive action |

---

## Template Reference

Use templates under `docs/templates/` when creating formal artifacts. Remove unused sections instead of leaving filler text.

| Template | Use For |
| --- | --- |
| `RESEARCH_FINDINGS_TEMPLATE.md` | Topic research and investigation findings |
| `ANALYSIS_DOCUMENT_TEMPLATE.md` | Formal analysis artifacts (business, feasibility, gap, impact, competitive, risk) |
| `REQUIREMENTS_DOCUMENT_TEMPLATE.md` | Requirements discovered from research or topics |
| `REQUIREMENT_CLARIFICATION_TEMPLATE.md` | Scope clarification notes before design |
| `EVIDENCE_TRACEABILITY_TEMPLATE.md` | Standalone evidence matrices |
| `TECHNICAL_SPIKE_TEMPLATE.md` | Time-scoped technical uncertainty investigations |
| `TECHNICAL_DESIGN_TEMPLATE.md` | Platform, infrastructure, shared, or cross-service design |
| `SERVICE_DESIGN_TEMPLATE.md` | Service-level design under `docs/design/` |
| `API_CONTRACT_TEMPLATE.md` | Standalone API-level contracts (use only when independent review is needed; otherwise embed in the service design) |
| `DECISION_RECORD_TEMPLATE.md` | Accepted implementation decisions under `docs/decisions/` |
| `IMPLEMENTATION_PLAN_TEMPLATE.md` | Date-scoped implementation or tranche plans |
| `FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md` | Executable implementation-slice indexes |
| `STAGE_DELIVERY_TASK_LIST_TEMPLATE.md` | Phase or tranche task lists with verification gates |
| `TEST_BREAKDOWN_TEMPLATE.md` | Standalone test and acceptance planning (only when warranted) |
| `DOC_MAINTENANCE_CHECKLIST.md` | Rename, move, archive, and reference cleanup work |
| `REFERENCE_DOCUMENT_TEMPLATE.md` | Stable reference entry documents |
