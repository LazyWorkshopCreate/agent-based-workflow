# Agent-Based Workflow Template

Chinese version: [README.zh-CN.md](README.zh-CN.md)

A ready-to-use repository template for **agent-driven software development** using GitHub Copilot (and Claude Code).

Clone this template, customize the project-specific sections, and start building with a structured, stage-based delivery lifecycle powered by AI agents.

## Quick Start (2 Steps)

1. **Clone this repository** to your local machine:
   ```bash
   git clone https://github.com/LazyWorkshopCreate/agent-based-workflow.git
   ```
2. **Copy the cloned folder path** and tell your AI assistant:
   > Please import prompts, skills, agents, and workflows from `{path-to-cloned-folder}` into this project, and adapt them to fit the project's actual setup.

The AI assistant will read the template structure, copy the relevant assets into your project, and customize `.github/copilot-instructions.md`, `AGENTS.md`, and `CLAUDE.md` based on your codebase.

## Quick Start (Manual)

1. **Copy this template** into your new project repository.
2. **Edit** `.github/copilot-instructions.md` — fill in the `[PROJECT CUSTOMIZATION]` sections with your repository purpose, code layout, service boundaries, and active working set.
3. **Edit** `AGENTS.md` and `CLAUDE.md` — add your repository's static facts (project structure, service list, runtime constraints).
4. **Create your first design doc** under `docs/design/` using a template from `docs/templates/`.
5. **Start working** — use the prompts and skills to drive development through the staged lifecycle.

## Repository Structure

```
.github/
  copilot-instructions.md           # Behavioral instructions for Copilot
  workflow-decision-tree.md         # Decision guide for choosing the right workflow
  workflow-lifecycle.md             # Full 12-stage lifecycle detail and subagent reference
  agents/                           # Parent-coordinated worker subagents
  prompts/                          # One-shot slash-command entry points
  skills/                           # Multi-step repeatable workflows
assets/                             # Visual assets (diagrams, article resources)
docs/
  README.md                         # Documentation management rules
  design/                           # Live technical design (source of truth)
  decisions/                        # Accepted implementation decisions
  plans/                            # Implementation baselines and sequencing
  status/                           # Active closure items and outstanding gaps
  reference/                        # Long-lived technical evidence
  templates/                        # Standard document structures
scripts/                            # Setup and installation scripts
AGENTS.md                           # Static repository facts (for Copilot)
CLAUDE.md                           # Static repository facts (for Claude Code)
README.zh-CN.md                     # Chinese README
```

## Delivery Lifecycle

Work progresses through 12 stages. Each stage has a primary skill, prompts for quick entry, and optional subagent delegation.

| Stage | Purpose | Skill | Quick Prompt |
| --- | --- | --- | --- |
| 1. Research | Investigate topics, technologies, domains | `discovery-workflow` (research) | `Conduct Research` |
| 2. Discover Requirements | Define requirements from research or topics | `discovery-workflow` (requirements) | `Discover Requirements` |
| 3. Clarify Scope | Resolve ambiguous requirements | `discovery-workflow` (clarification) | `Clarify Scope` |
| 4. Gather Evidence | Build evidence maps | `discovery-workflow` (evidence) | `Trace Evidence` |
| 5. Resolve Uncertainty | Investigate technical options | `discovery-workflow` (spike) | `Research Spike` |
| 6. Design | Draft technical design | `design-workflow` | `Draft Technical Design` |
| 7. Plan Delivery | Phase or tranche planning | — | `Plan Implementation` |
| 8. Break Down | Split into executable slices | `planning-workflow` (feature-breakdown) | `Break Down Implementation` |
| 9. Plan Verification | Layered test coverage | `planning-workflow` (test-breakdown) | `Break Down Verification` |
| 10. Execute | Code, verify, commit | `execution-workflow` (implementation) | `Run Slice` / `Run Plan` / `Run E2E Acceptance` |
| 11. Review | Prepare or process reviews | — | `Request Review` / `Process Feedback` |
| 12. Maintain Docs | Rename, move, archive | `document-lifecycle-workflow` | `Maintain Docs` |

### Cross-Cutting Capabilities

| Capability | Skill | Purpose |
| --- | --- | --- |
| Systematic Debugging | `execution-workflow` (debugging) | Root-cause-first debugging for failures |
| Test-Driven Development | `execution-workflow` (tdd) | Test-first feature or bugfix work |
| E2E Testing and Acceptance | `execution-workflow` (e2e-acceptance) | Full test suite execution with automated triage and acceptance gating |
| Parallel Agent Dispatch | `execution-workflow` (parallel-agents) | Coordinate independent parallel tasks |
| Isolated Workspace | `execution-workflow` (worktrees) | Git worktree setup for isolated execution |

### Visual Asset Generation

| Capability | Skill | Purpose |
| --- | --- | --- |
| Mermaid Diagram Rendering | `generate-mermaid-flowchart` | Render Mermaid diagrams to PNG/SVG via local `mmdc` CLI |
| AI Image Generation | `generate-ai-image` | Generate cover images and illustrations via OpenRouter API (two-step: prompt optimization → image generation) |

## Asset Types

| Asset | Location | Purpose |
| --- | --- | --- |
| **Prompts** | `.github/prompts/` | One-shot focused entry points for narrow tasks |
| **Skills** | `.github/skills/*/SKILL.md` | Multi-step repeatable workflows with staged reasoning |
| **Agents** | `.github/agents/` | Parent-coordinated worker subagents (never user-facing) |
| **Templates** | `docs/templates/` | Standard document structures for formal artifacts |

## Customization Guide

### Required Customization

1. **`.github/copilot-instructions.md`** — Replace all `[PROJECT CUSTOMIZATION]` blocks with your project details
2. **`AGENTS.md`** — Add your repository structure, service list, and static constraints
3. **`CLAUDE.md`** — Mirror the same static facts for Claude Code compatibility

### Optional Customization

- Add domain-specific agents under `.github/agents/`
- Add domain-specific prompts under `.github/prompts/`
- Add reference material under `docs/reference/`
- Add bounded execution scripts under `.github/skills/execution-workflow/modules/`
- Remove skills or prompts that don't apply to your project

## License

This template is provided as-is for internal use. Customize and extend as needed.
