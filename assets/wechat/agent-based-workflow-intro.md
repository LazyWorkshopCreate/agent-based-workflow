# 当 AI Agent 接管软件工程：一套开箱即用的研发工作流模板

> 从调研到设计，从拆解到编码，从验证到评审——让 GitHub Copilot 像一个有方法论的工程师一样交付。

---

## 一、你是不是也遇到过这些问题？

用 AI 写代码已经不稀奇了。但当你把一个真正的需求丢给 Copilot 或 Claude，经常会遇到这些情况：

- **上来就写代码**，没经过需求分析、没有设计文档、没有证据支撑
- **范围越写越大**，一个接口的修改牵连出三个服务的重构
- **没有可追溯性**，为什么这样设计、上下文从哪来、谁验证过——全靠记忆
- **文档和代码脱节**，改完代码忘了更新设计，设计里写的和实现的是两回事
- **调试靠玄学**，测试挂了就改代码，改完又挂，进入死循环

如果你踩过这些坑，那么今天介绍的这套 **Agent-Based Workflow Template** 可能正是你需要的。

---

## 二、它是什么？

这是一个**仓库级的 AI 研发工作流模板**。你可以把它复制到任何新项目中，配合 GitHub Copilot（也兼容 Claude Code）使用。

它的核心理念是：**不要让 AI 自由发挥，而是给它一套完整的工程方法论。**

具体来说，这个模板通过四类资产协同工作：

| 资产类型 | 位置 | 作用 |
|---------|------|------|
| **Prompts** | `.github/prompts/` | 一次性任务的快速入口，类似"快捷指令" |
| **Skills** | `.github/skills/*/SKILL.md` | 多步骤可复用工作流，包含分阶段推理逻辑 |
| **Agents** | `.github/agents/` | 由父级流程协调的专业子代理 |
| **Templates** | `docs/templates/` | 16 种正式文档模板，覆盖调研到归档 |

![四类资产协作关系](diagrams/asset-types-ai.png)

这四类资产不是孤立的——它们被组织到一个 **12 阶段的交付生命周期** 中，形成一条从"想法"到"可交付代码"的完整链路。

---

## 三、12 阶段交付生命周期

这套工作流把软件研发分为 12 个阶段。每个阶段都有对应的 Skill（工作流）和 Prompt（快捷入口），部分阶段还可以委派子 Agent 执行具体任务。

![交付生命周期](diagrams/delivery-lifecycle-ai.png)

**核心原则：每一步都有据可查，每一个交付切片一个 commit。**

### 阶段速览

| 阶段 | 做什么 | 对应 Skill | 快捷 Prompt |
|------|--------|-----------|-------------|
| 1. Research | 调研主题 / 技术 / 领域 | `topic-research-workflow` | `Conduct Research` |
| 2. Discover | 从调研提炼需求 | `requirements-discovery-workflow` | `Discover Requirements` |
| 3. Clarify | 澄清边界、归属、验收 | `requirements-clarification-workflow` | `Clarify Scope` |
| 4. Evidence | 建立证据映射 | `trace-evidence-workflow` | `Trace Evidence` |
| 5. Spike | 技术选型 / 可行性验证 | `create-technical-spike` | `Research Spike` |
| 6. Design | 技术设计 / API 契约 | `technical-design-workflow` | `Draft Technical Design` |
| 7. Plan | 制定阶段或分批计划 | — | `Plan Implementation` |
| 8. Break Down | 拆解为交付切片 | `breakdown-feature-implementation` | `Break Down Implementation` |
| 9. Verify Plan | 规划验证覆盖 | `breakdown-test` | `Break Down Verification` |
| 10. Execute | 编码、验证、提交 | `implementation-execution-workflow` | `Run Slice` / `Run Plan` / `Run E2E Acceptance` |
| 11. Review | 评审 / 处理评审反馈 | — | `Request Code Review` |
| 12. Maintain | 文档维护 | `document-lifecycle-workflow` | `Maintain Docs` |

---

## 四、四类资产怎么配合工作？

用一个例子来说明。假设你要给系统增加一个"优惠券服务"：

### Step 1：调研（Prompt → Skill → Agent）

你在 Copilot Chat 中使用 `Conduct Research` prompt：

> "帮我调研主流电商平台的优惠券系统设计模式"

Copilot 加载 `topic-research-workflow` Skill，按阶段执行：
1. 明确调研边界
2. 委派 **Evidence Scout** 子代理扫描仓库已有资料
3. 系统性调研技术方案和行业实践
4. 区分事实与推测
5. 对比多方案，输出调研报告（使用 `RESEARCH_FINDINGS_TEMPLATE.md`）

### Step 2：需求发现

基于调研结果，使用 `Discover Requirements` prompt，输出需求文档（`REQUIREMENTS_DOCUMENT_TEMPLATE.md`）。

### Step 3：技术设计

使用 `Design Service` prompt，产出服务设计文档（`SERVICE_DESIGN_TEMPLATE.md`），包含：
- 服务边界与职责
- 数据模型
- API 契约（请求/响应/校验/错误码）
- 架构图
- 模块划分

### Step 4：实施拆解

使用 `Break Down Implementation` prompt，将设计拆解为多个交付切片（`FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md`）：

| 切片 ID | 目标 | 前置条件 | 验证动作 | 通过信号 |
|---------|------|---------|---------|---------|
| S1 | 领域模型与数据库迁移 | 无 | 运行迁移脚本 | 表结构正确创建 |
| S2 | 核心 CRUD API | S1 | 单元测试 | 全部通过 |
| S3 | 使用规则引擎 | S2 | 集成测试 | 规则校验正确 |
| ... | ... | ... | ... | ... |

### Step 5：逐片执行

使用 `Run Slice` prompt，执行一个切片：
1. **Slice Boundary Auditor** 子代理先审计切片边界
2. **Delivery Slice Executor** 子代理执行实现
3. 编码 → 测试 → 验证 → 一个 commit
4. 如果测试失败，自动切换到 `systematic-debugging` 工作流

**关键约束：每次只执行一个切片，每个切片一个 commit，不跨界。**

![端到端示例：优惠券服务](diagrams/example-workflow-ai.png)

---

## 五、6 个专业子代理

这套系统内置了 6 个专业子代理（Agent），它们由 Skill 或 Prompt 协调调用，**不直接面向用户**：

| 子代理 | 角色 | 谁来调用 |
|--------|------|---------|
| **Evidence Scout** | 只读证据收集，不写代码 | 调研、设计阶段 |
| **Design Delta Drafter** | 对已有设计文档做定向修改 | 设计阶段 |
| **Slice Boundary Auditor** | 执行前审计切片边界 | 执行阶段 |
| **Delivery Slice Executor** | 实现一个切片的完整流程 | 执行阶段 |
| **Verification Gate Runner** | 独立运行验证流程 | 执行阶段 |
| **Document Ref Cleanup** | 文档重命名后更新引用 | 维护阶段 |

![子代理委派模型](diagrams/subagent-delegation-ai.png)

这种 **"父级协调 + 子代理执行"** 的模式，让每个代理的职责边界清晰，避免了"一个 Agent 什么都干"导致的范围膨胀问题。

---

## 六、16 种文档模板

别小看模板——在 AI 驱动的研发流程里，模板是**结构化输出**的保障。没有模板，AI 生成的文档就是一堆自由散文。

这套工作流提供了 16 种模板，覆盖从调研到归档的完整生命周期：

**前期阶段**
- `RESEARCH_FINDINGS_TEMPLATE.md` — 调研结果
- `ANALYSIS_DOCUMENT_TEMPLATE.md` — 正式分析文档（业务分析、可行性分析、差距分析等）
- `REQUIREMENTS_DOCUMENT_TEMPLATE.md` — 需求文档
- `REQUIREMENT_CLARIFICATION_TEMPLATE.md` — 需求澄清

**设计阶段**
- `TECHNICAL_SPIKE_TEMPLATE.md` — 技术 Spike
- `TECHNICAL_DESIGN_TEMPLATE.md` — 技术设计（平台/基础设施/跨服务）
- `SERVICE_DESIGN_TEMPLATE.md` — 服务设计
- `API_CONTRACT_TEMPLATE.md` — API 接口契约
- `EVIDENCE_TRACEABILITY_TEMPLATE.md` — 证据追踪矩阵
- `DECISION_RECORD_TEMPLATE.md` — 决策记录

**实施阶段**
- `IMPLEMENTATION_PLAN_TEMPLATE.md` — 实施计划
- `FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md` — 功能拆解
- `STAGE_DELIVERY_TASK_LIST_TEMPLATE.md` — 阶段任务清单
- `TEST_BREAKDOWN_TEMPLATE.md` — 测试拆解

**维护阶段**
- `DOC_MAINTENANCE_CHECKLIST.md` — 文档维护检查清单
- `REFERENCE_DOCUMENT_TEMPLATE.md` — 参考文档

---

## 七、跨阶段工程能力

除了 12 个阶段，这套系统还内置了 4 种**跨阶段工程能力**，可以叠加到任何主阶段上：

### 1. 系统性调试 `systematic-debugging`

当测试失败或行为异常时：
- **不猜**——先复现、收集证据
- 确认失败的层和边界
- 形成一个假设 → 用最小变更验证 → 确认根因 → 修复 → 回归验证

### 2. 测试驱动开发 `test-driven-development`

改动涉及行为变更且有自动化测试工具时：
- 先写最窄的失败测试
- 确认它因正确原因失败
- 实现最小代码变更
- 测试通过后才重构

### 3. 并行代理调度 `dispatching-parallel-agents`

当两个以上任务互不依赖时，可以安全并行：
- 不共享文件、分支状态、或切片依赖
- 不在一个计划内并行执行有序切片

### 4. 隔离工作区 `using-git-worktrees`

大范围实施前，用 Git worktree 创建隔离环境：
- 不干扰当前工作区
- 实施完成后合并回主分支

---

## 八、可视化资产生成

除了工程流程管控，这套模板还内置了两个**可视化资产生成 Skill**，让文档和文章里的图表不再靠手画：

### 1. Mermaid 图表渲染 `generate-mermaid-flowchart`

需要在文档或文章中插入流程图、时序图、类图？这个 Skill 会：
- 根据你的描述（或直接提供的 Mermaid 语法）生成 `.mmd` 源文件
- 调用本地 `mmdc` CLI 渲染成 PNG 或 SVG
- 自动将图片引用插入目标文档

支持的图表类型包括：`flowchart`、`sequenceDiagram`、`classDiagram`、`stateDiagram`、`erDiagram`、`gantt`、`pie`、`mindmap` 等。

**前置条件：** 安装 `@mermaid-js/mermaid-cli`（`npm install -g @mermaid-js/mermaid-cli`）。

> 💡 如果目标平台原生支持 Mermaid 渲染（如 GitHub Markdown），直接用内联代码块即可，不需要渲染成图片。

### 2. AI 图片生成 `generate-ai-image`

需要公众号封面图、文章插图、或其他精美的视觉素材？这个 Skill 采用**两步流程**：

1. **提示词优化**：先调用文本 LLM（默认 `gpt-4o-mini`），将你的描述转化为优化的图片生成提示词
2. **图片生成**：再调用图片生成模型（默认 Nano Banana 2 / `gemini-3.1-flash-image-preview`），产出最终图片

支持两种尺寸风格：
- **`cover`**：1792×1024 横版，适合微信公众号封面（满足最低 900×383 要求）
- **`illustration`**：1024×1024 方形，适合文章内插图

**前置条件：** 仓库根目录的 `.env` 文件中配置 `openrouter_url` 和 `openrouter_key`。

> 💡 AI 生成的图片中文字通常会变形，建议只描述视觉元素，避免让 AI 在图中写字。

---

## 九、工作流决策树

不知道从哪里开始？按照以下决策树判断：

```
广泛话题需要调研？              → topic-research-workflow
调研结果需要提炼需求？          → requirements-discovery-workflow
范围不清楚？                    → requirements-clarification-workflow
需要建立证据映射？              → trace-evidence-workflow
有技术不确定性？                → create-technical-spike
下一步是技术设计？              → technical-design-workflow
设计完了要做计划？              → Plan Implementation
计划有了要拆切片？              → breakdown-feature-implementation
需要独立的验证计划？            → breakdown-test
有切片等着执行？                → Run Slice / Run Plan
需要完整 E2E 测试和验收？        → Run E2E Acceptance
文档需要维护？                  → document-lifecycle-workflow
测试挂了，原因不明？            → systematic-debugging
互不依赖的任务要并行？          → dispatching-parallel-agents
需要 Mermaid 图表渲染？         → generate-mermaid-flowchart
需要 AI 生成封面图或插图？      → generate-ai-image
```

---

## 十、快速上手

### 1. 克隆模板

把这个模板仓库复制到你的新项目中。

### 2. 定制三个文件

| 文件 | 作用 | 定制内容 |
|------|------|---------|
| `.github/copilot-instructions.md` | Copilot 的行为规范 | 仓库用途、代码布局、架构边界 |
| `AGENTS.md` | Copilot 用的仓库静态事实 | 项目结构、服务列表、运行时约束 |
| `CLAUDE.md` | Claude Code 用的静态事实 | 同上 |

### 3. 创建第一份设计文档

```
docs/design/my-service.md  ← 用 SERVICE_DESIGN_TEMPLATE.md
```

### 4. 开始使用 Prompt

在 VS Code 的 Copilot Chat 中直接使用内置 Prompt，例如：

- `Conduct Research` — 启动调研
- `Clarify Scope` — 澄清需求
- `Draft Technical Design` — 开始设计
- `Break Down Implementation` — 拆解切片
- `Run Slice` — 执行一个切片
- `Run E2E Acceptance` — 运行完整 E2E 测试并自动验收

---

## 十一、适合谁？

这个模板适合以下场景：

- ✅ 需要 AI 协助**研发流程治理**的团队
- ✅ 希望把调研、需求、设计、实现、验证串成**统一闭环**的项目
- ✅ 需要通过文档驱动实现**边界、契约和可追溯性**
- ✅ 想把 Prompt / Skill / Agent / Template 组织成**稳定工程方法**的团队
- ✅ 已经在用 GitHub Copilot 但觉得"光写代码不够"的开发者

---

## 十二、设计哲学

这套工作流的核心信念可以总结为三句话：

> **1. AI 需要工程方法，而不仅仅是更好的 Prompt。**
>
> 单个 Prompt 能解决点状问题，但解决不了系统性的工程复杂度。Skill、Agent、Template 的分层组合才能形成可持续的工程方法。

> **2. 先设计，后编码；先验证，后提交。**
>
> 每一行代码都应该能追溯到一个设计决策，每一次提交都应该经过验证。这不是在限制 AI，而是在放大 AI 的工程价值。

> **3. 职责边界清晰，一次只做一件事。**
>
> 子代理只做执行，不做决策。每个切片一个 commit。每个阶段有明确的输入和输出。这种约束看似笨拙，实际上是工程可控性的根本保障。

---

## 结语

AI 编程的瓶颈早已不是"AI 能不能写代码"，而是**"AI 写出的代码能不能融入一个可控、可追溯、可验证的工程体系"**。

这套 Agent-Based Workflow Template 给出了一个答案：把 AI 写代码当作工程交付来管理，为 AI 赋予工作流、为工作流配备专业代理、为代理提供结构化模板。

**不是让 AI 更聪明，而是让 AI 更专业。**

---

*项目开源地址请关注后续更新。欢迎在评论区分享你在 AI 驱动研发中遇到的挑战和实践。*
