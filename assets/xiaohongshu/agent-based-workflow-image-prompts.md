# Agent-Based Workflow 小红书图片提示词

## 使用说明

- 本文档为两个版本分别提供 9 张图的 AI 生图提示词
- 版本 1 对应：`agent-based-workflow-9-page-copy-draft.md`
- 版本 2 对应：`agent-based-workflow-9-page-copy-v2.md`
- 这些提示词默认用于“先出底图/插图，再在设计工具里叠加文字”
- 不建议让 AI 直接生成带中文标题的整页成品，因为图片里的文字通常会变形

## 生成建议

- 推荐样式：`illustration`
- 推荐输出：1024×1024 正方形，用于小红书图文页更稳妥
- 推荐做法：每页先生成 2 到 4 张，从中挑 1 张最佳结果
- 每张图都应保留足够留白，方便后期叠加标题和正文

## PowerShell 调用示例

```powershell
.github/skills/generate-ai-image/scripts/generate-image.ps1 -Description "<PROMPT>" -Style illustration -OutputFile "assets/xiaohongshu/output/page-01-v1.png"
```

## 全局约束

每条提示词默认都包含以下隐含要求：

- square composition for a Xiaohongshu carousel post
- leave generous negative space for text overlay
- clean composition, readable focal point, not overcrowded
- no text, no letters, no numbers, no UI screenshots, no watermark
- not photorealistic, not 3D render, not corporate stock photo

---

# 版本 1：技术说明版提示词

## 视觉方向

- 更偏“工程方法论”
- 强调结构、流程、模块关系、系统感
- 色彩偏理性：白、浅灰、深蓝、青绿、少量橙色点缀
- 风格关键词：modern tech illustration, editorial infographic, clean flat design, blueprint-inspired, structured composition

## 第 1 张

- 对应页面：我给 Copilot 配了一套研发工作流
- 建议文件名：`page-01-v1.png`
- 提示词：

```text
A modern flat tech illustration for a Xiaohongshu carousel cover, square composition, showing an AI engineering workflow as a clean structured pipeline from research to design to planning to coding to verification to review. Visualize six connected stations with glowing documents, blueprints, code blocks, checklist cards, and approval markers flowing left to right. Use a bright white and light gray background with deep navy, cyan, teal, and small orange accents. The mood is precise, intelligent, professional, and engineering-focused. Keep the center-left as the main focal area and leave generous negative space in the upper and lower areas for Chinese text overlay. Editorial infographic style, clean shapes, subtle grid texture, minimal but high-end. No text, no letters, no numbers, no watermark, not photorealistic.
```

## 第 2 张

- 对应页面：你是不是也遇到过这些问题
- 建议文件名：`page-02-v1.png`
- 提示词：

```text
A conceptual editorial illustration for a Xiaohongshu carousel page about AI coding failure patterns, square composition. Show four small scenes arranged in a clean grid: an AI assistant rushing into code without planning, a tiny change triggering a large chain reaction of collapsing modules, mismatched design documents and code blocks drifting apart, and a chaotic debugging scene with tangled wires and warning icons. Use a calm white background with muted gray panels, deep blue outlines, red-orange warning accents, and a few teal highlights. The overall look should feel structured, analytical, and slightly tense, not messy or comic. Leave open negative space on the top and right side for text overlay. Clean editorial tech illustration, no text, no letters, no numbers.
```

## 第 3 张

- 对应页面：真正的问题不在 Prompt
- 建议文件名：`page-03-v1.png`
- 提示词：

```text
A split-scene conceptual illustration for a Xiaohongshu carousel page, square composition. On the left, a glowing AI spark shoots forward chaotically through floating code fragments with no boundaries. On the right, the same AI energy is guided through a clean structured framework of gates labeled visually as boundaries, order, evidence, and verification using abstract icons like frames, arrows, documents, and checkmarks but with no text. Use a white background, dark navy structure lines, cyan and teal glow, and restrained orange highlights. The mood is insightful and disciplined, like a visual argument about why workflow matters more than prompts alone. Leave clear negative space in the upper half for title and body text. Flat editorial tech style, no text, no watermark.
```

## 第 4 张

- 对应页面：这套模板由 4 类资产组成
- 建议文件名：`page-04-v1.png`
- 提示词：

```text
A clean four-part systems illustration for a Xiaohongshu carousel post, square composition. Depict four coordinated visual modules arranged in a balanced grid: an entry portal symbolizing prompts, a branching process engine symbolizing skills, a set of specialized worker bots symbolizing agents, and a stack of structured document frames symbolizing templates. Connect them with thin elegant lines to show collaboration. White background, soft gray card panels, deep navy outlines, teal and blue primary accents, with one warm orange accent to guide the eye. Make it feel like a professional product system diagram but more visual and friendly than technical documentation. Leave generous negative space in the upper-left and lower-left areas for text overlay. No text, no letters, no numbers.
```

## 第 5 张

- 对应页面：它把研发拆成 12 个阶段
- 建议文件名：`page-05-v1.png`
- 提示词：

```text
A refined lifecycle illustration for a Xiaohongshu carousel page, square composition. Show a circular or gently winding 12-step delivery lifecycle using abstract stage nodes connected by a clear path, with icons for research, requirements, clarification, evidence, spike, design, planning, breakdown, verification planning, execution, review, and maintenance. Make the path visually readable without labels, using symbolic objects such as magnifier, document, boundary frame, evidence folder, experiment spark, blueprint, roadmap, puzzle pieces, checklist, code block, review stamp, and archive box. Use a bright editorial look with white background, subtle grid texture, navy structure lines, blue-teal stage coloring, and small orange emphasis points. Leave negative space for overlay text, especially top center and bottom. No text or numbers.
```

## 第 6 张

- 对应页面：不是一个 Agent 什么都干
- 建议文件名：`page-06-v1.png`
- 提示词：

```text
A tech illustration showing parent coordination and specialized sub-agents, square composition. In the center, a calm orchestrator node or commander robot manages four surrounding specialist units: one investigating evidence with a magnifier, one auditing boundaries with a clipboard and frame markers, one assembling a single delivery slice with code blocks, and one running final acceptance with checkmarks and a finish gate. The scene should feel organized, modular, and intentionally separated, not crowded. Use white and light gray background, navy linework, teal and cyan highlights, and subtle orange for task handoff points. Keep a polished flat illustration style with strong visual hierarchy and generous empty space for text overlay. No text, no letters, no numbers.
```

## 第 7 张

- 对应页面：真正落地时怎么跑
- 建议文件名：`page-07-v1.png`
- 提示词：

```text
A step-by-step product workflow illustration for a Xiaohongshu carousel page, square composition. Show a realistic abstract example of building a coupon service through four structured stages: research and discovery at a desk with references, service design with blueprints and API blocks, implementation breakdown into smaller delivery slices, and controlled execution with verification checkpoints. Use clear forward movement from top-left to bottom-right. Style should be modern editorial tech infographic, with white background, cool blue and teal system colors, and orange checkpoint accents. The composition should feel practical and grounded, like a visual explanation of how complex work is broken into smaller verified steps. Leave open space for text overlay. No text, no letters, no numbers.
```

## 第 8 张

- 对应页面：这套方法最重要的约束
- 建议文件名：`page-08-v1.png`
- 提示词：

```text
A conceptual engineering-governance illustration for a Xiaohongshu carousel page, square composition. Show a strong orderly framework made of vertical and horizontal guides holding a workflow in place: blueprint before code, verification before release, traceability links between artifacts, and isolated delivery slices represented by neatly separated blocks. The feeling should be disciplined, rigorous, and trustworthy rather than bureaucratic. White background, subtle technical grid, deep navy framework lines, blue and teal flow elements, and orange highlights on key checkpoints. Leave clean negative space for overlaid Chinese text. Minimal editorial tech style, no text, no watermark, not photorealistic.
```

## 第 9 张

- 对应页面：谁适合用，去哪里拿
- 建议文件名：`page-09-v1.png`
- 提示词：

```text
A clean optimistic closing illustration for a Xiaohongshu carousel page, square composition. Show a small engineering team and an AI collaborator standing around an open repository portal or glowing toolkit, with structured documents, workflow cards, and code artifacts neatly arranged around them. The mood should feel open-source, practical, and ready to use, not flashy. Use bright white background, calm navy and teal palette, and a small amount of warm orange to suggest action. Leave a large clear area for final call-to-action text and repository link overlay. Flat editorial illustration, modern and professional, no text, no letters, no numbers.
```

---

# 版本 2：小红书卡片版提示词

## 视觉方向

- 更偏“平台传播感”
- 冲突感更强，主体更大，画面更抓眼球
- 保留技术感，但不要太像文档插图
- 色彩更鲜明：奶白底、深炭灰、亮红橙、亮蓝、青绿
- 风格关键词：bold editorial illustration, social media cover art, modern flat poster style, strong focal subject, clean negative space

## 第 1 张

- 对应页面：我给 Copilot 配了一套研发工作流
- 建议文件名：`page-01-v2.png`
- 提示词：

```text
A bold poster-like tech illustration for a Xiaohongshu carousel cover, square format. Show a large central AI assistant figure standing in front of a dramatic organized workflow path made of research files, design blueprints, modular task cards, code blocks, verification gates, and review stamps. The image should feel like transforming chaos into order. Use a creamy white background with strong charcoal lines, vivid electric blue, teal, and energetic orange-red accents. Make the focal point big and striking, with dynamic lighting and crisp shapes. Leave broad empty space in the top and lower-right for Chinese cover text. Modern social media editorial style, eye-catching but clean. No text, no letters, no numbers.
```

## 第 2 张

- 对应页面：这些 AI 编码翻车现场，你一定见过
- 建议文件名：`page-02-v2.png`
- 提示词：

```text
A striking social-media style illustration for a Xiaohongshu carousel page about common AI coding disasters, square composition. Show a dramatic scene with four vivid failure moments around a central stressed code workspace: uncontrolled code explosion, domino-effect architecture collapse, mismatched blueprint versus code fragments, and frantic debugging chaos with warning sparks. Keep it visually bold and immediately understandable. Use creamy off-white background, dark charcoal outlines, bright orange-red warnings, electric blue, and teal highlights. Strong contrast, poster-like composition, but still clean enough for text overlay. Leave open space at the top-left and bottom for overlay text. No text, no watermark, not photorealistic.
```

## 第 3 张

- 对应页面：真正的问题，不在 Prompt
- 建议文件名：`page-03-v2.png`
- 提示词：

```text
A bold conceptual editorial illustration for Xiaohongshu, square composition. Show two contrasting halves: on one side, a tiny floating prompt spark trying to control a huge chaotic machine and clearly failing; on the other side, a complete structured workflow framework calmly controlling the whole machine. Make the contrast dramatic and immediately readable. Use a clean cream background, dark graphite structure lines, bright blue and teal for workflow order, and sharp orange-red for chaos on the left side. Strong focal contrast, large shapes, visually punchy, with clear empty zones for text overlay. No text, no letters, no numbers.
```

## 第 4 张

- 对应页面：这套模板，只有 4 类核心资产
- 建议文件名：`page-04-v2.png`
- 提示词：

```text
A bold square editorial illustration for a Xiaohongshu carousel page showing four core building blocks of an AI workflow system. Depict four oversized modular cards or tiles with strong icons and physical presence: an entry gate, a process map, a team of specialist bots, and a structured document stack. Arrange them in a powerful composition with clear hierarchy and connecting energy lines. Use creamy white background, charcoal gray shadows, vivid blue and teal, and warm orange-red accent highlights. The image should feel modern, visual, and social-media friendly rather than technical documentation. Leave clear negative space for overlaid Chinese text. No text, no letters, no numbers.
```

## 第 5 张

- 对应页面：它把研发拆成了 12 个阶段
- 建议文件名：`page-05-v2.png`
- 提示词：

```text
A bold lifecycle poster illustration for a Xiaohongshu carousel page, square composition. Show a strong flowing path or loop made of twelve visible stage markers, each represented by a simple icon and arranged in a visually satisfying rhythm. The stages should feel like a journey from discovery to delivery to maintenance, with momentum and clarity. Use a cream background, dark charcoal path lines, bright blue and teal nodes, and orange-red emphasis points. Make the path visually striking and easy to grasp even without labels. Leave generous empty space for overlay text, especially in the top third. No text, no letters, no numbers.
```

## 第 6 张

- 对应页面：不是一个 Agent 什么都干
- 建议文件名：`page-06-v2.png`
- 提示词：

```text
A bold flat illustration for a Xiaohongshu carousel page about specialist sub-agents, square composition. Show one calm orchestrator figure in the center and several large distinct specialist characters around it, each with a unique tool and visual identity: evidence scout with magnifier, boundary auditor with frame and clipboard, delivery executor assembling code slices, acceptance runner with finish gate and quality seal. Make them visually separate and memorable, like a team poster. Use cream background, charcoal shapes, saturated blue and teal, and bright orange-red accents. Strong social-media composition, eye-catching and clean, with enough empty space for text overlay. No text, no letters, no numbers.
```

## 第 7 张

- 对应页面：真正落地时，它是这样跑的
- 建议文件名：`page-07-v2.png`
- 提示词：

```text
A bold sequential illustration for a Xiaohongshu carousel page showing how a coupon service gets built through workflow stages, square format. Show a large clear path moving through research, service design, sliced delivery tasks, and verified execution checkpoints. Make the slices feel tangible like clean stacked cards or modular blocks, each moving forward in order. Use cream background, dark gray linework, bright blue, teal, and vivid orange-red accents for checkpoints. The image should feel practical, energetic, and easy to understand at a glance. Leave a strong area of empty space for Chinese text overlay. No text, no letters, no numbers.
```

## 第 8 张

- 对应页面：这套方法最值钱的，是这些约束
- 建议文件名：`page-08-v2.png`
- 提示词：

```text
A powerful governance-themed illustration for a Xiaohongshu carousel page, square composition. Show bold structural rails, gates, and checkpoints holding a workflow together, with neat separated delivery blocks moving through them in order. The feeling should be strong, disciplined, and trustworthy, almost like a visual metaphor for engineering guardrails. Use creamy background, dark charcoal framework, bright electric blue and teal workflow elements, and vivid orange-red on approval checkpoints. Poster-like social media illustration with strong geometry and lots of clean space for overlaid Chinese text. No text, no letters, no numbers.
```

## 第 9 张

- 对应页面：谁适合用，去哪里拿
- 建议文件名：`page-09-v2.png`
- 提示词：

```text
A bold but clean closing illustration for a Xiaohongshu carousel page, square composition. Show a confident small engineering team and an AI collaborator opening a glowing open-source toolkit portal, with workflow cards, document stacks, and code modules floating neatly around them. The image should feel hopeful, practical, and ready-to-use, like inviting viewers to try the system themselves. Use cream background, deep charcoal lines, bright blue and teal, and a warm orange-red accent for the portal glow. Leave clear open space for final CTA and repository overlay. Modern flat editorial social-media style, no text, no letters, no numbers.
```

---

# 选用建议

## 如果你想更稳

- 优先用版本 1
- 适合：技术感更强、结构图更多、整体更像方法论分享

## 如果你想更像小红书

- 优先用版本 2
- 适合：封面更抓眼球、页面更像观点卡片、传播感更强

## 我建议的混合用法

- 第 1、2、3 页用版本 2
- 第 4、5、6、7、8 页用版本 1
- 第 9 页两版都可试，选更顺眼的一张

这样做的好处是：

- 前 3 页负责吸引点击和停留
- 中间页负责稳定传达结构信息
- 最后一页负责收尾和行动引导

---

# 额外提醒

- AI 生图只负责“底图/插图”，正文和标题建议后期手动排版
- 如果某一页生成结果太杂，优先在提示词里增加 `more negative space`, `fewer objects`, `single strong focal subject`
- 如果某一页太像企业海报，可以增加 `editorial illustration`, `magazine-like composition`, `calm and intelligent mood`
- 如果某一页颜色过重，可以增加 `bright white background`, `lighter composition`, `minimal clutter`