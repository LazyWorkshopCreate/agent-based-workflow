# Copilot Instructions

This file is the repository's behavioral instruction source for Copilot. It defines workspace rules, document governance, implementation baselines, and the staged working method that connects skills, prompts, agents, and templates into a coherent delivery system.

## Repository Purpose

<!-- [PROJECT CUSTOMIZATION] Replace this section with your repository's purpose -->
<!-- Example: This repository is a standalone implementation of [product/system]. -->
<!-- Example: Reference material under `ref/` and archived docs are evidence inputs, not runtime dependencies. -->

## Active Working Set

1. `docs/design/` is the live technical design source of truth.
2. `docs/plans/` contains current implementation baselines and approved sequencing.
3. `docs/decisions/` contains accepted constraints.
4. `docs/status/` contains active closure items.
5. `docs/reference/` contains long-lived technical evidence.
6. `docs/archive/` is historical only unless the user explicitly asks for historical research.
7. All active documentation must be written in English.

## Code And Architecture Boundaries

<!-- [PROJECT CUSTOMIZATION] Replace the rules below with your project-specific architecture constraints -->

1. Keep service boundaries aligned with `docs/design/`.
2. Keep runtime behavior aligned with documented design patterns.
3. Treat source directories as separate concerns; do not collapse unrelated responsibilities together.
4. Keep tenant routing, authorization, auditability, and error semantics explicit for every new endpoint or workflow.

## Evidence Rules

1. Every new endpoint or write workflow must be traceable to at least one data source and one behavior source such as reference code, captured behavior, or an accepted decision.
2. If evidence is incomplete, record an explicit closure item in the relevant design document or `docs/status/outstanding-items.md` instead of guessing.
3. Reference material can support traceability, but active design conclusions must be written into the live design set before coding starts.

## Planning Document Boundaries

1. Treat design documents under `docs/design/` as the coding-ready contract source for DTOs, validation, authorization, tenant scope, error behavior, and service-specific closure items.
2. Route unresolved gaps to `docs/status/outstanding-items.md` only when they are repository-wide or cross-service. Keep service-specific closure items in the corresponding design document.
3. Consolidate temporary review, validation, and discovery packs into active docs and archive them once their conclusions are absorbed.

## Document Rules

1. Use stable filenames without date prefixes in `docs/design/**`, `docs/status/**`, and `docs/reference/**`.
2. Use `YYYYMMDD_` prefixes in `docs/decisions/**`, `docs/plans/**`, and `docs/archive/**`.
3. Prefer templates in `docs/templates/` when creating or rewriting formal artifacts.
4. After renaming, moving, or archiving documents, update README entries and in-body references.
5. Do not treat `docs/archive/**` as the default working set.
6. Keep root `README.md` stable unless the user explicitly asks for repository-overview changes.
7. Keep root `AGENTS.md` and `CLAUDE.md` limited to static repository facts; behavioral instructions belong in `.github/copilot-instructions.md`.

## Implementation Expectations

1. Design before code for medium or large changes. Update the relevant document under `docs/design/` before or alongside code changes.
2. Service or module contracts must define request and response shape, validation, authorization, tenant scope, error behavior, and test expectations before implementation starts.
3. Prefer small, reviewable increments grounded in one domain or one capability family at a time.
4. When an implementation plan is expressed as delivery slices, require one completed slice per git commit unless the user explicitly asks for a different commit strategy.

## Verification And Debugging Expectations

1. Do not claim a change is complete, fixed, or passing without fresh verification evidence from the current run.
2. When verification fails or behavior is unexpected, stop speculative fixes and use root-cause-first debugging before changing more code.
3. Prefer worktree-first or other isolated branch setup for larger implementation or plan-execution runs so the main workspace stays stable.
4. Parallelize only when tasks are genuinely independent and do not share files, runtime state, or ordered slice dependencies.
5. For code-focused feature or bugfix work with a practical automated harness, prefer test-first changes and make the verification path explicit.

---

## Working Method Overview

This repository uses a staged delivery system built from four complementary asset types. Understanding when and how to use each type is essential for effective work in this codebase.

### Asset Types

| Asset | Location | Purpose | When to Use |
| --- | --- | --- | --- |
| **Prompts** | `.github/prompts/*.prompt.md` | One-shot focused entry points for narrow tasks | Task is clear, output is a single deliverable |
| **Skills** | `.github/skills/*/SKILL.md` | Multi-step repeatable workflows with staged reasoning | Task needs sequenced stages, bundled references, or subagent coordination |
| **Agents** | `.github/agents/*.agent.md` | Parent-coordinated worker subagents | A skill or prompt needs to delegate a bounded worker step |
| **Templates** | `docs/templates/*.md` | Standard document structures for formal artifacts | Creating or rewriting design, plan, decision, or evidence documents |

### Selection Principle

- Use a **prompt** for one narrow deliverable with a clear expected output.
- Use a **skill** for repeatable multi-step work that spans investigation, drafting, and verification.
- Skills and prompts are user-facing entry points. Agents are **never** direct user-facing starting points; they are delegated to by a parent skill or prompt.
- Use `.github/workflow-decision-tree.md` when the right entry point is unclear.

---

## Delivery Lifecycle

Work in this repository follows a staged lifecycle. Most stages have a primary skill and one or more prompts as quick entry points; some stages (Plan Delivery, Review) use prompts alone when the task is narrow enough. Do not skip stages unless evidence and scope are already explicit.

Decision records (`DECISION_RECORD_TEMPLATE.md`) can be produced at any stage when a material implementation decision is made. Place accepted decisions under `docs/decisions/`.

### Stage 1 — Research

**Trigger:** The starting point is a broad topic, technology, domain, or external system rather than a specific feature request. Structured investigation is needed before requirements can be defined.

- **Skill:** `topic-research-workflow`
- **Prompt:** `Conduct Research` (`conduct-research.prompt.md`)
- **Templates:** `RESEARCH_FINDINGS_TEMPLATE.md`, `ANALYSIS_DOCUMENT_TEMPLATE.md`
- **Subagent:** `Evidence Scout` — use when research scope includes examining existing project evidence.
- **Outcome:** Research findings document or analysis document with confirmed facts, options comparison, recommendations, and next-step guidance.
- If the topic is narrow enough to be a single technical decision, use Stage 5 (Technical Spike) instead.
- When the output is a formal analysis (business, feasibility, gap, impact, competitive, or risk analysis), use `ANALYSIS_DOCUMENT_TEMPLATE.md` instead of `RESEARCH_FINDINGS_TEMPLATE.md`.

### Stage 2 — Discover Requirements

**Trigger:** Research findings or a topic description need to be converted into concrete, actionable requirements before design can begin.

- **Skill:** `requirements-discovery-workflow`
- **Prompt:** `Discover Requirements` (`discover-requirements.prompt.md`)
- **Template:** `REQUIREMENTS_DOCUMENT_TEMPLATE.md`
- **Outcome:** Requirements document with functional requirements, non-functional requirements, acceptance criteria, and ownership boundaries.
- If requirements are already stated but ambiguous, skip to Stage 3 (Clarify Scope).
- If evidence gaps block requirements definition, use Stage 4 (Gather Evidence) first then return here.

### Stage 3 — Clarify Scope

**Trigger:** Request describes a capability but scope, ownership, or acceptance is ambiguous.

- **Skill:** `requirements-clarification-workflow`
- **Prompt:** `Clarify Scope` (`clarify-requirement-scope.prompt.md`)
- **Template:** `REQUIREMENT_CLARIFICATION_TEMPLATE.md`
- **Outcome:** Explicit scope boundary, owning service, acceptance signals, or a `blocked` record.
- If evidence provenance is the blocker, use Stage 4 first then return here.

### Stage 4 — Gather Evidence

**Trigger:** A service, feature, or design decision needs an explicit evidence map before design can proceed.

- **Skill:** `trace-evidence-workflow`
- **Prompt:** `Trace Evidence` (`trace-domain-evidence.prompt.md`)
- **Template:** `EVIDENCE_TRACEABILITY_TEMPLATE.md`
- **Subagent:** `Evidence Scout` — use for the first-pass read-only evidence sweep when scope is exactly one service, feature family, or design question.
- **Outcome:** Evidence matrix separating data evidence, behavior evidence, and design evidence from inferred references and unresolved gaps.

### Stage 5 — Resolve Technical Uncertainty

**Trigger:** A technical option or feasibility question blocks design or implementation.

- **Skill:** `create-technical-spike`
- **Prompt:** `Research Spike` (`create-technical-spike.prompt.md`)
- **Template:** `TECHNICAL_SPIKE_TEMPLATE.md`
- **Outcome:** Spike note with options, evidence comparison, recommendation, and follow-up.

### Stage 6 — Design

**Trigger:** Requirements are defined, scope is clarified, and the next step is a concrete design document.

- **Skill:** `technical-design-workflow` (platform, infrastructure, shared, or cross-service design)
- **Skill:** `service-delivery-workflow` (advancing one service from evidence into design closure and coding readiness)
- **Skill:** `api-contract-workflow` (one API endpoint or service contract)
- **Prompts:**
  - `Draft Design` (`draft-technical-design.prompt.md`) — platform, infrastructure, shared, or cross-service design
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

- **Skill:** `breakdown-feature-implementation`
- **Prompt:** `Break Down Implementation` (`breakdown-feature-implementation.prompt.md`)
- **Templates:** `FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md`, `STAGE_DELIVERY_TASK_LIST_TEMPLATE.md`
- **Outcome:** Slice index with prerequisites, verification actions, pass signals, and done criteria.

### Stage 9 — Plan Verification (When Needed)

**Trigger:** Verification risk is high — tenant isolation, cross-service flows, or 10+ distinct scenarios.

- **Skill:** `breakdown-test`
- **Prompt:** `Break Down Verification` (`breakdown-test-and-acceptance.prompt.md`)
- **Template:** `TEST_BREAKDOWN_TEMPLATE.md`
- **Outcome:** Layered verification checklist. By default, keep verification inside the implementation breakdown; split into a standalone test plan only when the trigger conditions above are met.

### Stage 10 — Execute

**Trigger:** Approved slices or a full approved plan are ready to code.

- **Skill:** `implementation-execution-workflow` (single-slice or plan mode)
- **Prompts:**
  - `Run Slice` (`run-slice.prompt.md`) — exactly one approved delivery slice
  - `Run Plan` (`run-plan.prompt.md`) — full approved multi-slice plan with worktree setup, per-slice logging, and merge-back
- **Subagents:**
  - `Slice Boundary Auditor` — pre-execution readiness check when boundaries or verification gates are unclear.
  - `Delivery Slice Executor` — the implementation pass for one approved slice (plan mode delegates each slice here).
  - `Verification Gate Runner` — separate bounded verification or final acceptance pass.
- **Execution rules:**
  - One active slice at a time. One completed slice per commit.
  - Prefer worktree-first execution for full-plan runs (`using-git-worktrees`).
  - If verification fails, switch to `systematic-debugging` before making more changes.
  - If a slice changes code behavior and a practical harness exists, prefer `test-driven-development` inside the slice.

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

- **Skill:** `systematic-debugging`
- **Trigger:** Test, build, probe, or runtime path fails and root cause is unknown.
- **Method:** Reproduce → narrow the failing boundary → collect evidence at that boundary → form one hypothesis → test with smallest change → confirm root cause → fix → verify.

### Test-Driven Development

- **Skill:** `test-driven-development`
- **Trigger:** A code-focused feature or bugfix changes behavior and a practical automated harness exists.
- **Method:** Write narrowest failing test → confirm it fails for the right reason → implement smallest code change → rerun → refactor only after green.

### Parallel Agent Dispatch

- **Skill:** `dispatching-parallel-agents`
- **Trigger:** 2+ independent tasks that do not share files, branch state, or ordered slice dependencies.
- **Rule:** Do not parallelize ordered slice execution inside one plan. Only parallelize independent support work.

### Isolated Workspace Setup

- **Skill:** `using-git-worktrees`
- **Trigger:** A slice or plan should run without disturbing the current workspace state.
- **Convention:** Prefer sibling worktree at `<repo-parent>/.worktrees/<plan-id>`. Use this skill before improvising path conventions.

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
| `Evidence Scout` | `trace-evidence-workflow`, design skills | Read-only evidence sweep for one service, feature, or design question |
| `Design Delta Drafter` | `technical-design-workflow` | Focused revision to exactly one existing design or contract document |
| `Slice Boundary Auditor` | `implementation-execution-workflow` | Audit one slice for missing prerequisites, scope creep, or verification gaps before execution |
| `Delivery Slice Executor` | `implementation-execution-workflow` | Execute one approved slice: implement, verify, log, and commit |
| `Verification Gate Runner` | `implementation-execution-workflow` | Run the narrowest bounded verification chain without editing code |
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

---

## Workflow Selection Quick Reference

When the right entry point is unclear, use `.github/workflow-decision-tree.md`. The abbreviated decision logic:

1. **Broad topic needing investigation?** → `topic-research-workflow` / `Conduct Research`
2. **Research findings need requirements definition?** → `requirements-discovery-workflow` / `Discover Requirements`
3. **Ambiguous scope?** → `requirements-clarification-workflow` / `Clarify Scope`
4. **Need evidence map?** → `trace-evidence-workflow` / `Trace Evidence`
5. **Technical uncertainty?** → `create-technical-spike` / `Research Spike`
6. **Service needs full lifecycle advancement?** → `service-delivery-workflow`
7. **Need design draft?** → `technical-design-workflow` / `Draft Design` / `Design Service` / `Design API Contract`
8. **Design stable, need delivery plan?** → `Plan Implementation`
9. **Plan exists, need slices?** → `breakdown-feature-implementation` / `Break Down Implementation`
10. **Need standalone verification planning?** → `breakdown-test` / `Break Down Verification`
11. **Approved plan, need coordinated execution?** → `implementation-execution-workflow` / `Run Plan`
12. **One approved slice, ready to code?** → `implementation-execution-workflow` / `Run Slice`
13. **Document maintenance only?** → `document-lifecycle-workflow` / `Maintain Docs`
14. **Failing test or unexpected behavior?** → `systematic-debugging`
15. **Independent parallel tasks?** → `dispatching-parallel-agents`
16. **Need isolated workspace?** → `using-git-worktrees`
17. **Code-focused bugfix with test harness?** → `test-driven-development`
18. **Need a Mermaid diagram rendered as PNG/SVG?** → `generate-mermaid-flowchart`
19. **Need an AI-generated cover image or illustration?** → `generate-ai-image`
20. **Review feedback to process?** → `Process Review Feedback`
21. **Ready for review handoff?** → `Request Code Review`

---

## Lifecycle Extension Points

This delivery lifecycle covers the design-to-code-to-review cycle. The following concerns are intentionally outside the default scope but can be added as project-specific stages, prompts, or skills when needed:

- **Deployment and release management** — CI/CD pipeline planning, release notes, rollback strategy.
- **Migration planning** — database schema changes, data migration, backward compatibility.
- **Monitoring and observability** — production alerting, tracing, health checks.
- **Incident response** — runbooks, escalation procedures, post-mortem templates.
- **Security review** — threat modeling, penetration testing, compliance checks.

Add domain-specific skills or prompts to cover these areas when your project requires them.

---

## Style

1. Be concise and concrete.
2. Prefer explicit boundaries, evidence, and closure items over vague summaries.
3. Challenge unsupported assumptions directly.
4. Unless explicitly requested, all produced artifacts must be written in English—this includes documentation, code comments, identifiers, log messages, and error text.
