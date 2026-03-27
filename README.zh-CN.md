# Agent-Based Workflow Template

适用于 **基于 Agent 的软件研发流程** 的通用仓库模板，可配合 GitHub Copilot（以及 Claude Code）使用。

你可以将这个模板仓库复制到新的项目中，在补充项目自身约束后，基于分阶段的工作流、Prompt、Skill、Agent 和文档模板开展研发工作。

对应英文版说明见 [README.md](README.md)。

## 快速开始（2 步）

1. **克隆本仓库**到本地：
   ```bash
   git clone https://github.com/LazyWorkshopCreate/agent-based-workflow.git
   ```
2. **复制克隆后的文件夹路径**，告诉你的 AI 助手：
   > 请帮我从 `{模板目录路径}` 引入 prompts、skills、agents 和 workflow 到本项目，并结合本项目的实际情况做适配。

AI 助手会读取模板结构，将相关资产复制到你的项目中，并根据你的代码库自动定制 `.github/copilot-instructions.md`、`AGENTS.md` 和 `CLAUDE.md`。

## 快速开始（手动）

1. 将这个模板复制到你的新项目仓库中。
2. 编辑 `.github/copilot-instructions.md`，补齐其中的 `[PROJECT CUSTOMIZATION]` 内容，包括：
   - 仓库用途
   - 代码目录结构
   - 架构边界
   - 当前有效工作集
3. 编辑 `AGENTS.md` 和 `CLAUDE.md`，补充仓库静态事实，例如：
   - 项目结构
   - 服务或模块列表
   - 运行时约束
4. 使用 `docs/templates/` 下的模板，在 `docs/design/` 中创建第一份设计文档。
5. 按照工作流决策树和各阶段 Prompt / Skill 开始推进研发。

## 仓库结构

```text
.github/
  copilot-instructions.md           # Copilot 的行为与工作方式规范
  workflow-decision-tree.md         # 工作流选择决策树
  workflow-lifecycle.md             # 完整 12 阶段生命周期说明与子代理参考
  agents/                           # 由父级工作流协调调用的子代理
  prompts/                          # 一次性、窄任务入口
  skills/                           # 可复用的多步骤工作流
assets/                             # 可视化资产（图表、文章素材）
docs/
  README.md                         # 文档管理规范
  design/                           # 当前技术设计，作为事实来源
  decisions/                        # 已接受的实现决策
  plans/                            # 实施计划、阶段计划、交付拆解
  status/                           # 当前待闭环项与执行状态
  reference/                        # 长期有效的技术参考资料
  templates/                        # 正式文档模板
scripts/                            # 安装与配置脚本
AGENTS.md                           # Copilot 使用的仓库静态事实
CLAUDE.md                           # Claude Code 使用的仓库静态事实
README.zh-CN.md                     # 中文 README
```

## 交付生命周期

这个模板将研发过程拆分为 12 个阶段。每个阶段都有对应的 Skill、Prompt，部分阶段还带有可委派的子 Agent。

| 阶段 | 目的 | 对应 Skill | 快捷 Prompt |
| --- | --- | --- | --- |
| 1. Research | 调研主题、技术、领域问题 | `discovery-workflow` (research) | `Conduct Research` |
| 2. Discover Requirements | 从调研或话题中提炼需求 | `discovery-workflow` (requirements) | `Discover Requirements` |
| 3. Clarify Scope | 澄清边界、归属、验收信号 | `discovery-workflow` (clarification) | `Clarify Scope` |
| 4. Gather Evidence | 建立证据映射 | `discovery-workflow` (evidence) | `Trace Evidence` |
| 5. Resolve Uncertainty | 处理技术不确定性 | `discovery-workflow` (spike) | `Research Spike` |
| 6. Design | 产出技术设计或接口契约 | `design-workflow` | `Draft Technical Design` |
| 7. Plan Delivery | 制定阶段或分批交付计划 | — | `Plan Implementation` |
| 8. Break Down | 拆解为可执行交付切片 | `planning-workflow` (feature-breakdown) | `Break Down Implementation` |
| 9. Plan Verification | 规划验证与验收覆盖 | `planning-workflow` (test-breakdown) | `Break Down Verification` |
| 10. Execute | 编码、验证、提交 | `execution-workflow` (implementation) | `Run Slice` / `Run Plan` / `Run E2E Acceptance` |
| 11. Review | 发起评审或处理评审反馈 | — | `Request Code Review` / `Process Review Feedback` |
| 12. Maintain Docs | 文档重命名、归档、清理引用 | `document-lifecycle-workflow` | `Maintain Docs` |

### 跨阶段工程能力

| 能力 | 对应 Skill | 用途 |
| --- | --- | --- |
| 系统性调试 | `execution-workflow` (debugging) | 根因优先的调试方法 |
| 测试驱动开发 | `execution-workflow` (tdd) | 先写测试再写代码 |
| E2E 测试与验收 | `execution-workflow` (e2e-acceptance) | 自动化全套测试执行、失败分类与验收决策 |
| 并行代理调度 | `execution-workflow` (parallel-agents) | 协调互不依赖的并行任务 |
| 隔离工作区 | `execution-workflow` (worktrees) | 通过 Git worktree 隔离执行环境 |

### 可视化资产生成

| 能力 | 对应 Skill | 用途 |
| --- | --- | --- |
| Mermaid 图表渲染 | `generate-mermaid-flowchart` | 使用本地 `mmdc` CLI 将 Mermaid 语法渲染为 PNG/SVG |
| AI 图片生成 | `generate-ai-image` | 通过 OpenRouter API 生成封面图和插图（两步流程：提示词优化 → 图片生成） |

## 四类资产

| 资产类型 | 位置 | 用途 |
| --- | --- | --- |
| Prompts | `.github/prompts/` | 面向单次任务的快速入口 |
| Skills | `.github/skills/*/SKILL.md` | 可复用的多步骤工作流 |
| Agents | `.github/agents/` | 由父级流程协调调用的子代理 |
| Templates | `docs/templates/` | 正式文档模板 |

## 推荐使用方式

### 1. 先明确入口阶段

如果不知道从哪里开始，优先查看：

- `.github/workflow-decision-tree.md`
- `.github/prompts/README.md`
- `.github/skills/README.md`

### 2. 先文档，后实现

对于中等及以上规模的变更，推荐遵循以下顺序：

1. 调研或分析
2. 需求发现与范围澄清
3. 技术设计
4. 实施计划与切片拆解
5. 编码执行与验证
6. 代码评审与文档维护

### 3. 保持活跃文档集整洁

活跃文档集中应只保留当前指导实现所需的内容：

- `docs/design/`：当前设计
- `docs/decisions/`：已接受决策
- `docs/plans/`：当前计划与拆解
- `docs/status/`：当前待闭环项
- `docs/reference/`：长期参考资料

历史研究、旧计划、已完成执行记录应移动到 `docs/archive/`。

## 模板覆盖范围

`docs/templates/` 已包含以下正式产物模板：

- 调研结果文档
- 分析文档
- 需求文档
- 需求澄清文档
- 技术 Spike 文档
- 技术设计文档
- 服务设计文档
- API 契约文档
- 证据追踪文档
- 决策记录文档
- 实施计划文档
- 功能拆解文档
- 阶段任务清单文档
- 测试拆解文档
- 文档维护检查清单
- 参考文档模板

## 需要你定制的内容

以下内容在模板仓库中保留为通用占位，需要你根据实际项目补齐：

### 必填项

1. `.github/copilot-instructions.md`
2. `AGENTS.md`
3. `CLAUDE.md`

### 可选扩展项

- 新增领域专用 Prompt
- 新增领域专用 Skill
- 新增领域专用 Agent
- 在 `docs/reference/` 中补充系统参考资料
- 按项目需要扩展发布、迁移、监控、安全评审等生命周期阶段

## 适用场景

这个模板适合以下类型的项目：

- 需要 AI 协助研发流程治理的项目
- 希望把调研、需求、设计、实现、验证串成统一闭环的团队
- 需要通过文档驱动实现边界、契约和可追溯性的项目
- 想把 Prompt / Skill / Agent / Template 组织成稳定工程方法的仓库

## 注意事项

- 活跃文档默认要求使用英文，这是一条仓库级规则。
- 中文 README 主要用于仓库说明和使用引导，不改变活跃设计文档必须使用英文的约束。
- 如果你要把这个模板用于具体业务仓库，建议先完成仓库用途、代码布局、设计边界和文档分类规则的定制。

## License

本模板按当前状态提供，供内部或项目级定制使用。你可以按需要继续扩展和裁剪。