# Agent-Based Workflow 小红书生图提示词（带中文文字版）

## 使用说明

- 这是一份单独用于测试“图片中直接生成中文文字”的提示词文档
- 它和 `agent-based-workflow-image-prompts.md` 的区别是：这里明确要求模型在画面中生成中文标题和少量中文短句
- 由于 AI 生图对中文排版稳定性通常较差，建议每张至少生成 3-5 次，从中挑选可用版本
- 如果某张图中文字严重变形，建议回退到“无字底图 + 后期手动叠字”的方案

## 生成建议

- 推荐样式：`illustration`
- 推荐输出比例：1024×1024
- 推荐模型：先用仓库默认模型测试，再按结果决定是否换模型
- 推荐用途：用于探索“能否直接生成带中文排版的小红书卡片”

## PowerShell 调用示例

```powershell
.github/skills/generate-ai-image/scripts/generate-image.ps1 -Description "<PROMPT>" -Style illustration -OutputFile "assets/xiaohongshu/output/page-01-v2-cn.png"
```

## 通用要求

以下要求已经在每条提示词中尽量体现，但你也可以按需补充：

- square Xiaohongshu carousel post
- clean editorial poster layout
- high readability Chinese typography
- large bold Chinese title
- short Chinese subtitle or bullet lines only
- avoid dense paragraphs
- no English text unless explicitly required
- no watermark
- not photorealistic

---

# 版本 1：技术说明版（带中文文字）

## 视觉方向

- 更偏理性、结构化、工程说明感
- 让中文文字像“杂志式技术卡片”而不是营销海报
- 文字量控制在“标题 + 2 到 4 行短句”
- 关键词：clean Chinese typography, editorial infographic poster, structured layout, magazine-like technology card

## 第 1 张

- 建议文件名：`page-01-v1-cn.png`
- 提示词：

```text
Create a square Xiaohongshu carousel poster in a modern editorial tech illustration style. The image should show a structured AI engineering workflow pipeline from research to design to planning to coding to verification to review, with clean white background, navy blue and teal accents, subtle orange highlights, and a calm professional mood. Leave the top-left and center-right areas for Chinese text. The poster must include clear simplified Chinese text integrated beautifully into the design, using large bold readable typography. Main Chinese title: “我给 Copilot 配了一套研发工作流”. Smaller subtitle below: “不是 Prompt 技巧，而是完整交付方法”. Add three short Chinese bullet lines in smaller clean type: “调研”, “设计”, “验证”. Make the Chinese text crisp, centered in the composition, high readability, minimal words, no English text, no watermark, not photorealistic.
```

## 第 2 张

- 建议文件名：`page-02-v1-cn.png`
- 提示词：

```text
Create a square Xiaohongshu technology poster with four failure scenes around an AI coding workspace: writing code too early, scope explosion, design and implementation mismatch, chaotic debugging. Style is clean editorial illustration with white background, deep gray and navy linework, orange-red warning accents, and teal highlights. Integrate bold simplified Chinese text as part of the poster layout. Main title at top: “你是不是也遇到过这些问题”. Add four short Chinese lines in separate card areas: “上来就写代码”, “范围越写越大”, “文档和代码脱节”, “测试一挂就盲改”. Make the Chinese text large and very readable, with generous spacing, like a magazine infographic cover. No English text, no watermark, not photorealistic.
```

## 第 3 张

- 建议文件名：`page-03-v1-cn.png`
- 提示词：

```text
Create a square conceptual editorial tech poster with a split scene: on the left a chaotic AI prompt spark failing to control a machine, on the right a structured workflow framework guiding the same machine. White background, navy and teal structure lines, orange-red chaos accents. Add elegant simplified Chinese typography directly into the image. Main title: “真正的问题不在 Prompt”. Add four short Chinese keyword labels arranged neatly near the structured side: “边界”, “顺序”, “证据”, “验证”. Add one short subtitle in smaller readable Chinese text: “系统复杂度要靠工作流来管”. Make the composition intelligent, calm, and highly readable. No English text except the word Prompt in the title, no watermark.
```

## 第 4 张

- 建议文件名：`page-04-v1-cn.png`
- 提示词：

```text
Create a square editorial infographic poster for Xiaohongshu showing four coordinated modules in a clean grid on a white background: an entry gate, a process engine, specialist bots, and structured documents. Use navy, blue, teal, and a small orange accent. The poster must include simplified Chinese labels in large clean typography. Main title: “这套模板由 4 类资产组成”. On four separate cards, place these exact Chinese labels with smaller English terms below or beside them if possible: “Prompt 任务入口”, “Skill 多步骤流程”, “Agent 专业执行角色”, “Template 结构化输出模板”. The overall look should feel high-end, structured, readable, like a technology magazine graphic. No extra English text beyond the four terms, no watermark.
```

## 第 5 张

- 建议文件名：`page-05-v1-cn.png`
- 提示词：

```text
Create a square lifecycle poster for Xiaohongshu, clean technology editorial style, bright white background with subtle grid, navy and teal path lines, orange highlight nodes. Show a flowing 12-stage product delivery lifecycle with symbolic icons. Integrate simplified Chinese typography directly in the poster. Main title: “它把研发拆成 12 个阶段”. Add three grouped Chinese stage lines in readable text blocks: “调研 / 需求 / 澄清 / 证据 / Spike”, “设计 / 计划 / 拆解 / 验证规划”, “执行 / 评审 / 文档维护”. Add one smaller summary line: “每一步都有输入、输出和边界”. Make the Chinese text visually clean, balanced, and not overcrowded. No watermark.
```

## 第 6 张

- 建议文件名：`page-06-v1-cn.png`
- 提示词：

```text
Create a square team-style editorial illustration for Xiaohongshu showing one central orchestrator and four specialist sub-agents around it, each with a distinct role and tool. White and light gray background, navy outlines, teal and blue highlights, small orange accents. Add simplified Chinese poster text directly into the composition. Main title: “不是一个 Agent 什么都干”. Add four short role labels near the specialist figures: “证据收集”, “边界审计”, “切片实现”, “最终验收”. Add a smaller footer line: “父级协调，子代理执行”. Typography should be large, clean, and visually integrated like a modern magazine poster. No watermark.
```

## 第 7 张

- 建议文件名：`page-07-v1-cn.png`
- 提示词：

```text
Create a square Xiaohongshu editorial infographic poster showing a coupon service being built through four clear workflow stages: research, design, sliced delivery, and verification. White background, cool blue and teal system colors, orange checkpoint accents, practical and structured mood. Include simplified Chinese text directly in the image with high readability. Main title: “真正落地时怎么跑”. Add four large short step labels: “先调研”, “再设计”, “再拆切片”, “再逐片验证”. Add a smaller summary line: “不是一口气生成一大坨代码”. Keep the poster clean, balanced, and readable. No watermark.
```

## 第 8 张

- 建议文件名：`page-08-v1-cn.png`
- 提示词：

```text
Create a square governance-themed technology poster for Xiaohongshu, showing a strong orderly framework with gates, rails, checkpoints, and neatly separated delivery blocks. Style is flat editorial infographic, white background, navy structure lines, teal and blue flow elements, orange approval points. Integrate simplified Chinese text directly into the image. Main title: “这套方法最重要的约束”. Add five stacked Chinese principle lines in bold readable type: “先设计，后编码”, “先验证，后提交”, “每一步都可追溯”, “每个切片一个 commit”, “子代理不越界”. Make the typography elegant and structured like a high-end technology poster. No watermark.
```

## 第 9 张

- 建议文件名：`page-09-v1-cn.png`
- 提示词：

```text
Create a square optimistic closing poster for Xiaohongshu showing a small engineering team and an AI collaborator around an open-source workflow toolkit. Bright white background, calm navy and teal palette, small orange glow accents, practical and ready-to-use mood. Add simplified Chinese text directly in the poster. Main title: “谁适合用，去哪里拿”. Add two short audience lines: “适合想把 AI 纳入工程体系的团队”, “适合想把调研到验证串成闭环的开发者”. Add one clear Chinese line for the repository area: “开源仓库”. Reserve a neat visual block below it for a link-like area but do not render a full URL if the typography becomes unstable. Clean editorial poster style, no watermark.
```

---

# 版本 2：小红书卡片版（带中文文字）

## 视觉方向

- 更偏传播感和卡片感
- 标题更大，图形更强，文字更少
- 中文更像“小红书封面 + 卡片页”
- 关键词：bold Chinese poster, social media card, high contrast, strong focal subject, minimal text blocks

## 第 1 张

- 建议文件名：`page-01-v2-cn.png`
- 提示词：

```text
Create a bold square Xiaohongshu cover poster with a large central AI figure and a dramatic organized workflow path behind it. Use cream white background, charcoal gray structure lines, vivid electric blue, teal, and orange-red accents. Strong focal point, social-media poster energy, lots of clean space. Integrate large simplified Chinese typography directly into the image. Main cover title: “我给 Copilot 配了一套研发工作流”. Secondary short line: “不是 Prompt，是完整流程”. Add one punchy short line near the bottom: “别再让 AI 上来就乱写代码”. Typography should be very large, bold, clean, modern, and easy to read. No English text except Copilot and Prompt, no watermark.
```

## 第 2 张

- 建议文件名：`page-02-v2-cn.png`
- 提示词：

```text
Create an exact 1024x1024 square Xiaohongshu social-media poster with four dramatic AI coding failure moments around a central workspace. Cream background, dark charcoal outlines, bright orange-red warnings, electric blue and teal highlights. Strong contrast, visually punchy, but clean. Add large simplified Chinese title text: “这些 AI 编码翻车现场，你一定见过”. Render exactly four label cards only, one in each quadrant, with these exact simplified Chinese labels and positions: top-left “上来就写”, top-right “范围失控”, bottom-left “设计对不上”, bottom-right “测试就盲改”. Each label must appear exactly once. Do not repeat, duplicate, or add any extra Chinese label text. Keep the composition square, not portrait, not tall, not vertical. If the layout feels crowded, simplify the illustration instead of repeating text. The poster should feel instantly readable and highly shareable. No watermark.
```

## 第 3 张

- 建议文件名：`page-03-v2-cn.png`
- 提示词：

```text
Create a bold square conceptual poster for Xiaohongshu with two contrasting halves: a tiny prompt trying and failing to control a huge chaotic machine, versus a complete workflow calmly controlling the same machine. Cream background, dark graphite lines, bright blue and teal order, orange-red chaos. Add large simplified Chinese title: “真正的问题，不在 Prompt”. Add one short strong subtitle: “Prompt 只能解决点状问题”. Add one final short line: “系统复杂度，要靠工作流来管”. Typography should be large, bold, crisp, minimal, and poster-like. No watermark.
```

## 第 4 张

- 建议文件名：`page-04-v2-cn.png`
- 提示词：

```text
Create a bold square editorial card for Xiaohongshu showing four oversized modular blocks with strong icons: entry gate, process map, specialist bots, and document stack. Cream background, charcoal shadows, vivid blue and teal, warm orange-red highlights. Add large simplified Chinese title: “这套模板，只有 4 类核心资产”. Add four clean short labels on separate cards: “Prompt”, “Skill”, “Agent”, “Template”. Add one smaller Chinese line under the grid: “入口、流程、执行、输出模板”. Keep the text crisp and minimal, very readable, like a premium social-media infographic. No watermark.
```

## 第 5 张

- 建议文件名：`page-05-v2-cn.png`
- 提示词：

```text
Create a bold square lifecycle poster for Xiaohongshu with a strong flowing path or loop representing 12 delivery stages. Cream background, charcoal path lines, bright blue and teal nodes, orange-red emphasis points. Add large simplified Chinese title text: “它把研发拆成了 12 个阶段”. Add one bold summary line: “不是一步做完，而是分阶段推进”. Add three short grouped text blocks: “调研到 Spike”, “设计到计划”, “执行到维护”. Make the typography large and social-media friendly, with a clear hierarchy and strong readability. No watermark.
```

## 第 6 张

- 建议文件名：`page-06-v2-cn.png`
- 提示词：

```text
Create an exact 1024x1024 square flat team-poster illustration for Xiaohongshu showing one orchestrator in the center and exactly four specialist characters around it. Cream background, charcoal shapes, saturated blue and teal, bright orange-red accents. Add strong simplified Chinese title text: "不是一个 Agent 什么都干". Label the center orchestrator figure with exactly the text "主代理". Render exactly four short bold role tags, each appearing exactly once and attached to one surrounding specialist only: top-left "审计边界", top-right "收集证据", bottom-left "实现切片", bottom-right "最终验收". The only Chinese text allowed in the entire image is: the title "不是一个 Agent 什么都干", the center label "主代理", the four role tags "审计边界" / "收集证据" / "实现切片" / "最终验收", and the footer "分工清楚，范围才不会失控". Do not generate any other Chinese characters. If in doubt, omit rather than invent. Keep the composition square, not portrait, not tall, not vertical. If the layout feels crowded, simplify the illustration instead of adding text. Make the Chinese typography big, clean, and integrated into the poster layout. No watermark.
```

## 第 7 张

- 建议文件名：`page-07-v2-cn.png`
- 提示词：

```text
Create an exact 1024x1024 square sequential social-media card for Xiaohongshu showing a coupon service moving through research, design, sliced delivery, and verification checkpoints. Cream background, dark gray linework, bright blue, teal, and vivid orange-red checkpoint accents. Add large simplified Chinese title: “真正落地时，它是这样跑的”. Add four short bold step labels: “先调研”, “再设计”, “再拆切片”, “再逐片验证”. Add one short statement line: “不会直接吐给你一大坨代码”. Keep the composition square, not portrait, not tall, not vertical. Strong composition, high readability, no watermark.
```

## 第 8 张

- 建议文件名：`page-08-v2-cn.png`
- 提示词：

```text
Create a powerful square poster for Xiaohongshu showing bold structural rails, gates, and checkpoints holding a workflow together, with separated delivery blocks moving through them in order. Cream background, dark charcoal framework, bright electric blue and teal workflow elements, vivid orange-red approval accents. Add large simplified Chinese title: “这套方法最值钱的，是这些约束”. Add four bold stacked lines: “先设计，后编码”, “先验证，后提交”, “每一步可追溯”, “子代理不越界”. Optional fifth smaller line: “每个切片一个 commit”. Typography should be bold, minimal, and very readable. No watermark.
```

### 第 8 张修订版

- 当模型容易把“每一步可追溯”写错时，改用下面这条更稳
- 建议文件名：`page-08-v2-cn.png`
- 修订提示词：

```text
Create an exact 1024x1024 square flat team illustration for Xiaohongshu showing two or three engineer characters working within a disciplined, gate-checked workflow: one character reviewing a design document before touching a keyboard, and another holding a verified checklist before submitting work. Cream background, charcoal shapes, saturated blue and teal, bright orange-red accents. Flat character illustration style, matching the visual tone of a modern social-media engineering poster. Add large simplified Chinese title: "这套方法最值钱的，是这些约束". Add exactly two bold stacked principle lines: "先设计，后编码", "先验证，后提交". The only Chinese text allowed in the entire image is the title "这套方法最值钱的，是这些约束" and the two principle lines. Do not generate any other Chinese characters. Keep the composition square, not portrait, not tall, not vertical. Typography should be bold, minimal, and very readable. No watermark.
```

## 第 9 张

- 建议文件名：`page-09-v2-cn.png`
- 提示词：

```text
Create an exact 1024x1024 square bold but clean closing poster for Xiaohongshu showing an engineering team and an AI collaborator opening a glowing open-source toolkit portal. Cream background, deep charcoal lines, bright blue and teal, orange-red portal glow. Add large simplified Chinese title: “谁适合用，去哪里拿”. Add two short lines: “想把 AI 纳入可控研发体系的人”, “这套模板会很适合你”. Add one bold short line near the bottom: “开源仓库”. Keep the composition square, not portrait, not tall, not vertical. Keep the design like a premium Xiaohongshu card with large readable typography and a clear CTA area. No watermark.
```

---

# 使用建议

## 如果你坚持让图片里直接带中文

- 先优先试版本 2
- 因为它每页字更少，模型更容易生成相对可读的中文

## 如果你希望最终成片更稳

- 先用这份文档测试 1-3 张
- 如果中文效果不稳定，再回退到无字底图方案

## 我最建议优先测试的 3 张

- `page-01-v2-cn.png`
- `page-02-v2-cn.png`
- `page-08-v2-cn.png`

原因：

- 这 3 张最能看出模型对大标题和短句中文的稳定度
- 一旦这 3 张效果好，其余页面通常也能沿用同一策略

---

# 额外优化建议

- 如果中文太乱，补充：`very large simplified Chinese text only, minimal characters, poster typography, high readability`
- 如果文字和图抢位置，补充：`clean text box area, strong margin, less background detail behind text`
- 如果画面太像营销海报，补充：`calm intelligent tone, technology editorial style, not commercial advertisement`
- 如果字太小，补充：`oversized title typography, short subtitle only, no paragraph text`