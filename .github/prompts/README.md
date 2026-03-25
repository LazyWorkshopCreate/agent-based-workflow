# Prompt Index

One-shot slash-command entry points for the staged delivery lifecycle.

## Scope And Evidence

| Prompt | File | Use For |
| --- | --- | --- |
| Conduct Research | `conduct-research.prompt.md` | Structured research on a topic, technology, or domain |
| Discover Requirements | `discover-requirements.prompt.md` | Define requirements from research findings or topic input |
| Clarify Scope | `clarify-requirement-scope.prompt.md` | Resolve ambiguous scope, ownership, or acceptance before design |
| Research Spike | `create-technical-spike.prompt.md` | Investigate one technical uncertainty or evidence gap |
| Trace Evidence | `trace-domain-evidence.prompt.md` | Map evidence for a service, feature, or design decision |

## Design

| Prompt | File | Use For |
| --- | --- | --- |
| Draft Technical Design | `draft-technical-design.prompt.md` | Platform, infrastructure, shared, or cross-service design |
| Design Service | `design-service.prompt.md` | Exactly one backend service design |
| Design API Contract | `design-api-contract.prompt.md` | One API endpoint or contract |

## Delivery Planning

| Prompt | File | Use For |
| --- | --- | --- |
| Plan Implementation | `plan-service-implementation.prompt.md` | Tranche or phase delivery planning |
| Break Down Implementation | `breakdown-feature-implementation.prompt.md` | Split scope into executable delivery slices |
| Break Down Verification | `breakdown-test-and-acceptance.prompt.md` | Standalone verification or acceptance planning |

## Execution

| Prompt | File | Use For |
| --- | --- | --- |
| Run Plan | `run-plan.prompt.md` | Full approved multi-slice plan execution with worktree setup |
| Run Slice | `run-slice.prompt.md` | Exactly one approved delivery slice execution |
| Run E2E Acceptance | `run-e2e-acceptance.prompt.md` | Full E2E test suite execution with automated triage and acceptance gating |

## Review And Handoff

| Prompt | File | Use For |
| --- | --- | --- |
| Request Code Review | `request-code-review.prompt.md` | Prepare a concise review packet |
| Process Review Feedback | `process-code-review-feedback.prompt.md` | Classify and triage review comments |

## Documentation Maintenance

| Prompt | File | Use For |
| --- | --- | --- |
| Maintain Docs | `maintain-docs.prompt.md` | Document rename, move, archive, or cleanup |

## Prompt-To-Subagent Routing

| Prompt | Can Delegate To |
| --- | --- |
| Conduct Research | Evidence Scout |
| Discover Requirements | Evidence Scout (via trace-evidence-workflow) |
| Clarify Scope | Evidence Scout (via trace-evidence-workflow) |
| Research Spike | (none by default) |
| Trace Evidence | Evidence Scout |
| Draft Technical Design | Design Delta Drafter, Evidence Scout |
| Design Service | Design Delta Drafter, Evidence Scout |
| Design API Contract | Design Delta Drafter, Evidence Scout |
| Plan Implementation | (none by default) |
| Break Down Implementation | (none by default) |
| Run Plan | Slice Boundary Auditor, Delivery Slice Executor, Verification Gate Runner |
| Run Slice | Slice Boundary Auditor, Delivery Slice Executor, Verification Gate Runner |
| Run E2E Acceptance | E2E Acceptance Runner, Verification Gate Runner |
| Break Down Verification | (none by default) |
| Request Code Review | (none by default) |
| Process Review Feedback | (none by default) |
| Maintain Docs | Document Ref Cleanup Executor |

## Related Assets

- [Skills](../skills/README.md) — multi-step workflows
- [Workflow Decision Tree](../workflow-decision-tree.md) — choosing the right entry point
- [Templates](../../docs/templates/README.md) — standard document structures
- [Copilot Instructions](../copilot-instructions.md) — full behavioral rules
