# Workflow Decision Tree

Use this guide to choose the right local skill or prompt. See [skills/README.md](skills/README.md) for workflow details and [prompts/README.md](prompts/README.md) for slash-command entry points.

## Start Here

1. Is the starting point a broad topic, technology, domain, or external system that needs structured investigation?
   - Use `discovery-workflow` (module: `research`) or the `Conduct Research` prompt.
   - If the topic is narrow enough to be a single technical decision, use `discovery-workflow` (module: `spike`) instead.
2. Do research findings or a topic description need to be converted into concrete requirements?
   - Use `discovery-workflow` (module: `requirements`) or the `Discover Requirements` prompt.
   - If requirements already exist but are ambiguous, skip to step 3.
   - If evidence gaps block requirements definition, use `discovery-workflow` (module: `evidence`) first then return here.
3. Is the request ambiguous about scope, ownership, or acceptance?
   - Use `discovery-workflow` (module: `clarification`) or the `Clarify Scope` prompt.
   - If missing evidence is the blocker, use `discovery-workflow` (module: `evidence`) for that evidence question and then return to clarification.
4. Is the main need an evidence map across data sources, reference code, and active docs?
   - Use `discovery-workflow` (module: `evidence`) or the `Trace Evidence` prompt.
   - When the evidence map exists only to unblock clarification, spike, or design work, return the evidence result to that parent workflow instead of treating traceability as the final deliverable.
5. Is there technical uncertainty or an option tradeoff that blocks progress?
   - Use `discovery-workflow` (module: `spike`) or the `Research Spike` prompt.
6. Is one service or domain being advanced from evidence into design closure and coding readiness?
   - Use `design-workflow` (module: `service-delivery`).
7. Is the next step design drafting?
   - Use `Draft Technical Design` for platform, infrastructure, shared, or cross-service design → `design-workflow` (module: `technical-design`).
   - Use `Design Service` for exactly one backend service → `design-workflow` (module: `service-delivery`).
   - Use `Design API Contract` for one API-level contract → `design-workflow` (module: `api-contract`).
8. Is the design stable and now needs delivery planning?
   - Use `Plan Implementation` for tranche or phase planning.
9. Is the work already planned and now needs executable slices?
   - Use `planning-workflow` (module: `feature-breakdown`) or `Break Down Implementation`.
10. Is verification planning the main deliverable?
    - Use `planning-workflow` (module: `test-breakdown`) or `Break Down Verification`.
11. Is an approved multi-slice plan ready to be coordinated end to end?
    - Use `execution-workflow` (module: `implementation`) or the `Run Plan` prompt.
12. Is one approved slice ready to be coded now?
    - Use `execution-workflow` (module: `implementation`) or the `Run Slice` prompt.
13. Is the next step running full E2E, integration, or acceptance test suites with automated triage?
    - Use `execution-workflow` (module: `e2e-acceptance`) or the `Run E2E Acceptance` prompt.
14. Is the task document maintenance only?
    - Use `document-lifecycle-workflow` or `Maintain Docs`.

## Cross-Cutting Engineering Checks

1. Is the current task blocked by a failing test, unexpected runtime behavior, or an unclear root cause?
   - Use `execution-workflow` (module: `debugging`).
2. Are there 2 or more independent investigations or worker tasks that do not share files, branch state, or ordered slice dependencies?
   - Use `execution-workflow` (module: `parallel-agents`).
3. Does the work need an isolated workspace or dedicated branch and worktree before implementation starts?
   - Use `execution-workflow` (module: `worktrees`).
4. Is the next step a code-focused feature or bugfix with a practical automated harness or failing-first verification asset?
   - Use `execution-workflow` (module: `tdd`).
5. Does the task need a Mermaid diagram rendered as a standalone PNG or SVG image?
   - Use `generate-mermaid-flowchart`.
   - If the target platform natively renders Mermaid (e.g., GitHub markdown), use inline Mermaid code blocks instead.
6. Does the task need an AI-generated cover image, illustration, or visual beyond what technical diagrams can produce?
   - Use `generate-ai-image`.
   - Requires `.env` file at repository root with `openrouter_url` and `openrouter_key`.
7. Is the main ask to evaluate review comments before making changes?
   - Use the `Process Review Feedback` prompt.
8. Is the main ask to prepare a concise review packet after changes are implemented?
   - Use the `Request Code Review` prompt.

## Selection Notes

- Prefer prompts for one-shot outputs.
- Prefer skills for repeatable multi-step workflows.
- Cross-cutting engineering skills can layer on top of the primary stage workflow when debugging, worktree setup, review handling, or safe parallelization becomes the immediate need.
- Treat the workflows above as the primary entry points. The custom agents under `.github/agents/` are parent-coordinated worker roles, not primary user-facing starting points.
- Keep evidence gathering, design closure, implementation slicing, and slice execution as separate stages unless the user explicitly asks to collapse them.

## Parent-Coordinated Subagents

All agents listed below are parent-coordinated subagents. They are not direct user entry points and should be delegated to by a skill or prompt rather than invoked as standalone workflows.

- `Evidence Scout`: Use inside `trace-evidence-workflow` or evidence-sensitive design work when the first need is a read-only evidence sweep for exactly one service, feature family, or design question.
- `Design Delta Drafter`: Use inside `Draft Technical Design`, `Design Service`, or `Design API Contract` when scope is already stable and the task is a focused revision to exactly one existing design or contract document.
- `Slice Boundary Auditor`: Use inside `Run Slice` or `Run Plan` before execution when a slice boundary, prerequisite set, or verification gate is still unclear.
- `Delivery Slice Executor`: Use inside `Run Slice` or `Run Plan` for the actual implementation pass of exactly one approved delivery slice.
- `Verification Gate Runner`: Use inside `Run Slice` or `Run Plan` when bounded verification or final acceptance should stay separate from the implementation pass.
- `E2E Acceptance Runner`: Use inside `Run E2E Acceptance` or `Run Plan` (plan-level acceptance) to execute the full acceptance pipeline — infrastructure discovery, multi-layer test execution, failure triage, auto-remediation, and acceptance decision.
- `Document Ref Cleanup Executor`: Use inside `document-lifecycle-workflow` or `Maintain Docs` after one rename, move, archive, or layout cleanup to update README entries, indexes, and stale references.
