# Skill Index

Reusable multi-step workflows for the staged delivery lifecycle.

## Usage Notes

- Skills are discovered by the agent from SKILL.md files in each skill directory.
- Each skill can reference templates, subagents, and other skills.
- Skills are user-facing entry points. Agents under `.github/agents/` are parent-coordinated and should not be invoked directly.

## Skill Catalog

| Skill | Directory | Use For |
| --- | --- | --- |
| Discovery | `discovery-workflow` | Research, requirements discovery, clarification, evidence tracing, technical spikes — load the matching module |
| Design | `design-workflow` | Technical design, API contracts, service delivery closure — load the matching module |
| Planning | `planning-workflow` | Implementation breakdown and test/acceptance breakdown — load the matching module |
| Execution | `execution-workflow` | Slice or plan execution, worktrees, TDD, E2E acceptance, parallel agents, debugging — load the matching module |
| Document Lifecycle | `document-lifecycle-workflow` | Rename, move, archive, or clean up docs |
| Generate Mermaid Flowchart | `generate-mermaid-flowchart` | Render Mermaid diagrams to PNG/SVG via local mmdc CLI |
| Generate AI Image | `generate-ai-image` | Generate cover images and illustrations via OpenRouter API (two-step: prompt optimization → image generation) |

### Discovery Workflow Modules

| Module | File | Use For |
| --- | --- | --- |
| Research | `modules/research.md` | Structured investigation before requirements |
| Requirements | `modules/requirements.md` | Convert findings into actionable requirements |
| Clarification | `modules/clarification.md` | Resolve ambiguous scope before design |
| Evidence | `modules/evidence.md` | Build evidence maps for decisions or design |
| Spike | `modules/spike.md` | Investigate one technical uncertainty |

### Design Workflow Modules

| Module | File | Use For |
| --- | --- | --- |
| Technical Design | `modules/technical-design.md` | Platform, infrastructure, shared, or cross-service design |
| API Contract | `modules/api-contract.md` | One API endpoint or service contract |
| Service Delivery | `modules/service-delivery.md` | Advance a service from evidence into coding readiness |

### Planning Workflow Modules

| Module | File | Use For |
| --- | --- | --- |
| Feature Breakdown | `modules/feature-breakdown.md` | Split scope into executable delivery slices |
| Test Breakdown | `modules/test-breakdown.md` | Layered verification and acceptance planning |

### Execution Workflow Modules

| Module | File | Use For |
| --- | --- | --- |
| Implementation | `modules/implementation.md` | Execute one approved slice or full plan |
| Worktrees | `modules/worktrees.md` | Set up isolated branch and worktree |
| TDD | `modules/tdd.md` | Test-first feature or bugfix work |
| E2E Acceptance | `modules/e2e-acceptance.md` | Full test suite execution with automated triage and acceptance gating |
| Parallel Agents | `modules/parallel-agents.md` | Coordinate independent parallel tasks |
| Debugging | `modules/debugging.md` | Root-cause debugging for failures |

## Choosing Between Prompts And Skills

- Use a **prompt** for one narrow deliverable with a clear expected output.
- Use a **skill** for repeatable multi-step work that spans investigation, drafting, and verification.
- Use `.github/workflow-decision-tree.md` when the right entry point is unclear.

## Related Assets

- [Prompts](../prompts/README.md) — one-shot entry points
- [Workflow Decision Tree](../workflow-decision-tree.md) — choosing the right entry point
- [Templates](../../docs/templates/README.md) — standard document structures
- [Copilot Instructions](../copilot-instructions.md) — full behavioral rules
