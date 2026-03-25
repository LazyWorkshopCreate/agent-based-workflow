# Skill Index

Reusable multi-step workflows for the staged delivery lifecycle.

## Usage Notes

- Skills are discovered by the agent from SKILL.md files in each skill directory.
- Each skill can reference templates, subagents, and other skills.
- Skills are user-facing entry points. Agents under `.github/agents/` are parent-coordinated and should not be invoked directly.

## Skill Catalog

| Skill | Directory | Use For |
| --- | --- | --- |
| Topic Research | `topic-research-workflow` | Structured research on topics, technologies, or domains |
| Requirements Discovery | `requirements-discovery-workflow` | Discover and define requirements from research or topics |
| Requirements Clarification | `requirements-clarification-workflow` | Clarify ambiguous scope before design |
| Trace Evidence | `trace-evidence-workflow` | Build evidence maps for services, features, or design decisions |
| Technical Spike | `create-technical-spike` | Investigate technical uncertainty |
| Technical Design | `technical-design-workflow` | Draft or revise technical design documents |
| API Contract | `api-contract-workflow` | Draft or revise API endpoint contracts |
| Service Delivery | `service-delivery-workflow` | Advance a service from evidence into coding readiness |
| Implementation Execution | `implementation-execution-workflow` | Execute approved slices or multi-slice plans |
| Breakdown Feature | `breakdown-feature-implementation` | Split scope into executable delivery slices |
| Breakdown Test | `breakdown-test` | Layered verification and acceptance planning |
| Document Lifecycle | `document-lifecycle-workflow` | Rename, move, archive, or clean up docs |
| Systematic Debugging | `systematic-debugging` | Root-cause debugging for failures |
| Dispatching Parallel Agents | `dispatching-parallel-agents` | Coordinate independent parallel tasks |
| Using Git Worktrees | `using-git-worktrees` | Isolated workspace setup |
| Test-Driven Development | `test-driven-development` | Test-first feature or bugfix work |
| Generate Mermaid Flowchart | `generate-mermaid-flowchart` | Render Mermaid diagrams to PNG/SVG via local mmdc CLI |
| Generate AI Image | `generate-ai-image` | Generate cover images and illustrations via OpenRouter API (two-step: prompt optimization → image generation) |

## Choosing Between Prompts And Skills

- Use a **prompt** for one narrow deliverable with a clear expected output.
- Use a **skill** for repeatable multi-step work that spans investigation, drafting, and verification.
- Use `.github/workflow-decision-tree.md` when the right entry point is unclear.

## Related Assets

- [Prompts](../prompts/README.md) — one-shot entry points
- [Workflow Decision Tree](../workflow-decision-tree.md) — choosing the right entry point
- [Templates](../../docs/templates/README.md) — standard document structures
- [Copilot Instructions](../copilot-instructions.md) — full behavioral rules
