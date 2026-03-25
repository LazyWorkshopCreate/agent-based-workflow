[CmdletBinding()]
param(
    [ValidateSet('v1', 'v2', 'v1-text', 'v2-text', 'all')]
    [string]$Set = 'v2',

    [ValidateSet('illustration', 'cover')]
    [string]$Style = 'illustration',

    [int[]]$Pages,

    [string]$ImageModel,

    [switch]$OptimizePrompt,

    [switch]$DryRun
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

$repoRoot = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..\..'))
$generatorScript = Join-Path $repoRoot '.github\skills\generate-ai-image\scripts\generate-image.ps1'
$outputRoot = Join-Path $PSScriptRoot 'output'

if (-not (Test-Path $generatorScript)) {
    throw "Generator script not found: $generatorScript"
}

if (-not (Test-Path $outputRoot)) {
    New-Item -ItemType Directory -Path $outputRoot | Out-Null
}

function New-PromptItem {
    param(
        [Parameter(Mandatory)] [int]$Page,
        [Parameter(Mandatory)] [string]$Variant,
        [Parameter(Mandatory)] [string]$Prompt
    )

    $fileVariant = switch ($Variant) {
        'v1-text' { 'v1-cn' }
        'v2-text' { 'v2-cn' }
        default { $Variant }
    }

    [pscustomobject]@{
        Page = $Page
        Variant = $Variant
        Prompt = $Prompt.Trim()
        FileName = ('page-{0:D2}-{1}.png' -f $Page, $fileVariant)
    }
}

function Get-PromptSet {
    param(
        [Parameter(Mandatory)] [string]$Name
    )

    switch ($Name) {
        'v1' {
            return @(
                (New-PromptItem -Page 1 -Variant 'v1' -Prompt @'
A modern flat tech illustration for a Xiaohongshu carousel cover, square composition, showing an AI engineering workflow as a clean structured pipeline from research to design to planning to coding to verification to review. Visualize six connected stations with glowing documents, blueprints, code blocks, checklist cards, and approval markers flowing left to right. Use a bright white and light gray background with deep navy, cyan, teal, and small orange accents. The mood is precise, intelligent, professional, and engineering-focused. Keep the center-left as the main focal area and leave generous negative space in the upper and lower areas for Chinese text overlay. Editorial infographic style, clean shapes, subtle grid texture, minimal but high-end. No text, no letters, no numbers, no watermark, not photorealistic.
'@)
                (New-PromptItem -Page 2 -Variant 'v1' -Prompt @'
A conceptual editorial illustration for a Xiaohongshu carousel page about AI coding failure patterns, square composition. Show four small scenes arranged in a clean grid: an AI assistant rushing into code without planning, a tiny change triggering a large chain reaction of collapsing modules, mismatched design documents and code blocks drifting apart, and a chaotic debugging scene with tangled wires and warning icons. Use a calm white background with muted gray panels, deep blue outlines, red-orange warning accents, and a few teal highlights. The overall look should feel structured, analytical, and slightly tense, not messy or comic. Leave open negative space on the top and right side for text overlay. Clean editorial tech illustration, no text, no letters, no numbers.
'@)
                (New-PromptItem -Page 3 -Variant 'v1' -Prompt @'
A split-scene conceptual illustration for a Xiaohongshu carousel page, square composition. On the left, a glowing AI spark shoots forward chaotically through floating code fragments with no boundaries. On the right, the same AI energy is guided through a clean structured framework of gates labeled visually as boundaries, order, evidence, and verification using abstract icons like frames, arrows, documents, and checkmarks but with no text. Use a white background, dark navy structure lines, cyan and teal glow, and restrained orange highlights. The mood is insightful and disciplined, like a visual argument about why workflow matters more than prompts alone. Leave clear negative space in the upper half for title and body text. Flat editorial tech style, no text, no watermark.
'@)
                (New-PromptItem -Page 4 -Variant 'v1' -Prompt @'
A clean four-part systems illustration for a Xiaohongshu carousel post, square composition. Depict four coordinated visual modules arranged in a balanced grid: an entry portal symbolizing prompts, a branching process engine symbolizing skills, a set of specialized worker bots symbolizing agents, and a stack of structured document frames symbolizing templates. Connect them with thin elegant lines to show collaboration. White background, soft gray card panels, deep navy outlines, teal and blue primary accents, with one warm orange accent to guide the eye. Make it feel like a professional product system diagram but more visual and friendly than technical documentation. Leave generous negative space in the upper-left and lower-left areas for text overlay. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 5 -Variant 'v1' -Prompt @'
A refined lifecycle illustration for a Xiaohongshu carousel page, square composition. Show a circular or gently winding 12-step delivery lifecycle using abstract stage nodes connected by a clear path, with icons for research, requirements, clarification, evidence, spike, design, planning, breakdown, verification planning, execution, review, and maintenance. Make the path visually readable without labels, using symbolic objects such as magnifier, document, boundary frame, evidence folder, experiment spark, blueprint, roadmap, puzzle pieces, checklist, code block, review stamp, and archive box. Use a bright editorial look with white background, subtle grid texture, navy structure lines, blue-teal stage coloring, and small orange emphasis points. Leave negative space for overlay text, especially top center and bottom. No text or numbers.
'@)
                (New-PromptItem -Page 6 -Variant 'v1' -Prompt @'
A tech illustration showing parent coordination and specialized sub-agents, square composition. In the center, a calm orchestrator node or commander robot manages four surrounding specialist units: one investigating evidence with a magnifier, one auditing boundaries with a clipboard and frame markers, one assembling a single delivery slice with code blocks, and one running final acceptance with checkmarks and a finish gate. The scene should feel organized, modular, and intentionally separated, not crowded. Use white and light gray background, navy linework, teal and cyan highlights, and subtle orange for task handoff points. Keep a polished flat illustration style with strong visual hierarchy and generous empty space for text overlay. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 7 -Variant 'v1' -Prompt @'
A step-by-step product workflow illustration for a Xiaohongshu carousel page, square composition. Show a realistic abstract example of building a coupon service through four structured stages: research and discovery at a desk with references, service design with blueprints and API blocks, implementation breakdown into smaller delivery slices, and controlled execution with verification checkpoints. Use clear forward movement from top-left to bottom-right. Style should be modern editorial tech infographic, with white background, cool blue and teal system colors, and orange checkpoint accents. The composition should feel practical and grounded, like a visual explanation of how complex work is broken into smaller verified steps. Leave open space for text overlay. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 8 -Variant 'v1' -Prompt @'
A conceptual engineering-governance illustration for a Xiaohongshu carousel page, square composition. Show a strong orderly framework made of vertical and horizontal guides holding a workflow in place: blueprint before code, verification before release, traceability links between artifacts, and isolated delivery slices represented by neatly separated blocks. The feeling should be disciplined, rigorous, and trustworthy rather than bureaucratic. White background, subtle technical grid, deep navy framework lines, blue and teal flow elements, and orange highlights on key checkpoints. Leave clean negative space for overlaid Chinese text. Minimal editorial tech style, no text, no watermark, not photorealistic.
'@)
                (New-PromptItem -Page 9 -Variant 'v1' -Prompt @'
A clean optimistic closing illustration for a Xiaohongshu carousel page, square composition. Show a small engineering team and an AI collaborator standing around an open repository portal or glowing toolkit, with structured documents, workflow cards, and code artifacts neatly arranged around them. The mood should feel open-source, practical, and ready to use, not flashy. Use bright white background, calm navy and teal palette, and a small amount of warm orange to suggest action. Leave a large clear area for final call-to-action text and repository link overlay. Flat editorial illustration, modern and professional, no text, no letters, no numbers.
'@)
            )
        }
        'v2' {
            return @(
                (New-PromptItem -Page 1 -Variant 'v2' -Prompt @'
A bold poster-like tech illustration for a Xiaohongshu carousel cover, square format. Show a large central AI assistant figure standing in front of a dramatic organized workflow path made of research files, design blueprints, modular task cards, code blocks, verification gates, and review stamps. The image should feel like transforming chaos into order. Use a creamy white background with strong charcoal lines, vivid electric blue, teal, and energetic orange-red accents. Make the focal point big and striking, with dynamic lighting and crisp shapes. Leave broad empty space in the top and lower-right for Chinese cover text. Modern social media editorial style, eye-catching but clean. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 2 -Variant 'v2' -Prompt @'
A striking social-media style illustration for a Xiaohongshu carousel page about common AI coding disasters, square composition. Show a dramatic scene with four vivid failure moments around a central stressed code workspace: uncontrolled code explosion, domino-effect architecture collapse, mismatched blueprint versus code fragments, and frantic debugging chaos with warning sparks. Keep it visually bold and immediately understandable. Use creamy off-white background, dark charcoal outlines, bright orange-red warnings, electric blue, and teal highlights. Strong contrast, poster-like composition, but still clean enough for text overlay. Leave open space at the top-left and bottom for overlay text. No text, no watermark, not photorealistic.
'@)
                (New-PromptItem -Page 3 -Variant 'v2' -Prompt @'
A bold conceptual editorial illustration for Xiaohongshu, square composition. Show two contrasting halves: on one side, a tiny floating prompt spark trying to control a huge chaotic machine and clearly failing; on the other side, a complete structured workflow framework calmly controlling the whole machine. Make the contrast dramatic and immediately readable. Use a clean cream background, dark graphite structure lines, bright blue and teal for workflow order, and sharp orange-red for chaos on the left side. Strong focal contrast, large shapes, visually punchy, with clear empty zones for text overlay. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 4 -Variant 'v2' -Prompt @'
A bold square editorial illustration for a Xiaohongshu carousel page showing four core building blocks of an AI workflow system. Depict four oversized modular cards or tiles with strong icons and physical presence: an entry gate, a process map, a team of specialist bots, and a structured document stack. Arrange them in a powerful composition with clear hierarchy and connecting energy lines. Use creamy white background, charcoal gray shadows, vivid blue and teal, and warm orange-red accent highlights. The image should feel modern, visual, and social-media friendly rather than technical documentation. Leave clear negative space for overlaid Chinese text. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 5 -Variant 'v2' -Prompt @'
A bold lifecycle poster illustration for a Xiaohongshu carousel page, square composition. Show a strong flowing path or loop made of twelve visible stage markers, each represented by a simple icon and arranged in a visually satisfying rhythm. The stages should feel like a journey from discovery to delivery to maintenance, with momentum and clarity. Use a cream background, dark charcoal path lines, bright blue and teal nodes, and orange-red emphasis points. Make the path visually striking and easy to grasp even without labels. Leave generous empty space for overlay text, especially in the top third. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 6 -Variant 'v2' -Prompt @'
A bold flat illustration for a Xiaohongshu carousel page about specialist sub-agents, square composition. Show one calm orchestrator figure in the center and several large distinct specialist characters around it, each with a unique tool and visual identity: evidence scout with magnifier, boundary auditor with frame and clipboard, delivery executor assembling code slices, acceptance runner with finish gate and quality seal. Make them visually separate and memorable, like a team poster. Use cream background, charcoal shapes, saturated blue and teal, and bright orange-red accents. Strong social-media composition, eye-catching and clean, with enough empty space for text overlay. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 7 -Variant 'v2' -Prompt @'
A bold sequential illustration for a Xiaohongshu carousel page showing how a coupon service gets built through workflow stages, square format. Show a large clear path moving through research, service design, sliced delivery tasks, and verified execution checkpoints. Make the slices feel tangible like clean stacked cards or modular blocks, each moving forward in order. Use cream background, dark gray linework, bright blue, teal, and vivid orange-red accents for checkpoints. The image should feel practical, energetic, and easy to understand at a glance. Leave a strong area of empty space for Chinese text overlay. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 8 -Variant 'v2' -Prompt @'
A powerful governance-themed illustration for a Xiaohongshu carousel page, square composition. Show bold structural rails, gates, and checkpoints holding a workflow together, with neat separated delivery blocks moving through them in order. The feeling should be strong, disciplined, and trustworthy, almost like a visual metaphor for engineering guardrails. Use creamy background, dark charcoal framework, bright electric blue and teal workflow elements, and vivid orange-red on approval checkpoints. Poster-like social media illustration with strong geometry and lots of clean space for overlaid Chinese text. No text, no letters, no numbers.
'@)
                (New-PromptItem -Page 9 -Variant 'v2' -Prompt @'
A bold but clean closing illustration for a Xiaohongshu carousel page, square composition. Show a confident small engineering team and an AI collaborator opening a glowing open-source toolkit portal, with workflow cards, document stacks, and code modules floating neatly around them. The image should feel hopeful, practical, and ready-to-use, like inviting viewers to try the system themselves. Use cream background, deep charcoal lines, bright blue and teal, and a warm orange-red accent for the portal glow. Leave clear open space for final CTA and repository overlay. Modern flat editorial social-media style, no text, no letters, no numbers.
'@)
            )
        }
        'v1-text' {
            return @(
                (New-PromptItem -Page 1 -Variant 'v1-text' -Prompt @'
Create a square Xiaohongshu carousel poster in a modern editorial tech illustration style. The image should show a structured AI engineering workflow pipeline from research to design to planning to coding to verification to review, with clean white background, navy blue and teal accents, subtle orange highlights, and a calm professional mood. Leave the top-left and center-right areas for Chinese text. The poster must include clear simplified Chinese text integrated beautifully into the design, using large bold readable typography. Main Chinese title: “我给 Copilot 配了一套研发工作流”. Smaller subtitle below: “不是 Prompt 技巧，而是完整交付方法”. Add three short Chinese bullet lines in smaller clean type: “调研”, “设计”, “验证”. Make the Chinese text crisp, centered in the composition, high readability, minimal words, no English text, no watermark, not photorealistic.
'@)
                (New-PromptItem -Page 2 -Variant 'v1-text' -Prompt @'
Create a square Xiaohongshu technology poster with four failure scenes around an AI coding workspace: writing code too early, scope explosion, design and implementation mismatch, chaotic debugging. Style is clean editorial illustration with white background, deep gray and navy linework, orange-red warning accents, and teal highlights. Integrate bold simplified Chinese text as part of the poster layout. Main title at top: “你是不是也遇到过这些问题”. Add four short Chinese lines in separate card areas: “上来就写代码”, “范围越写越大”, “文档和代码脱节”, “测试一挂就盲改”. Make the Chinese text large and very readable, with generous spacing, like a magazine infographic cover. No English text, no watermark, not photorealistic.
'@)
                (New-PromptItem -Page 3 -Variant 'v1-text' -Prompt @'
Create a square conceptual editorial tech poster with a split scene: on the left a chaotic AI prompt spark failing to control a machine, on the right a structured workflow framework guiding the same machine. White background, navy and teal structure lines, orange-red chaos accents. Add elegant simplified Chinese typography directly into the image. Main title: “真正的问题不在 Prompt”. Add four short Chinese keyword labels arranged neatly near the structured side: “边界”, “顺序”, “证据”, “验证”. Add one short subtitle in smaller readable Chinese text: “系统复杂度要靠工作流来管”. Make the composition intelligent, calm, and highly readable. No English text except the word Prompt in the title, no watermark.
'@)
                (New-PromptItem -Page 4 -Variant 'v1-text' -Prompt @'
Create a square editorial infographic poster for Xiaohongshu showing four coordinated modules in a clean grid on a white background: an entry gate, a process engine, specialist bots, and structured documents. Use navy, blue, teal, and a small orange accent. The poster must include simplified Chinese labels in large clean typography. Main title: “这套模板由 4 类资产组成”. On four separate cards, place these exact Chinese labels with smaller English terms below or beside them if possible: “Prompt 任务入口”, “Skill 多步骤流程”, “Agent 专业执行角色”, “Template 结构化输出模板”. The overall look should feel high-end, structured, readable, like a technology magazine graphic. No extra English text beyond the four terms, no watermark.
'@)
                (New-PromptItem -Page 5 -Variant 'v1-text' -Prompt @'
Create a square lifecycle poster for Xiaohongshu, clean technology editorial style, bright white background with subtle grid, navy and teal path lines, orange highlight nodes. Show a flowing 12-stage product delivery lifecycle with symbolic icons. Integrate simplified Chinese typography directly in the poster. Main title: “它把研发拆成 12 个阶段”. Add three grouped Chinese stage lines in readable text blocks: “调研 / 需求 / 澄清 / 证据 / Spike”, “设计 / 计划 / 拆解 / 验证规划”, “执行 / 评审 / 文档维护”. Add one smaller summary line: “每一步都有输入、输出和边界”. Make the Chinese text visually clean, balanced, and not overcrowded. No watermark.
'@)
                (New-PromptItem -Page 6 -Variant 'v1-text' -Prompt @'
Create a square team-style editorial illustration for Xiaohongshu showing one central orchestrator and four specialist sub-agents around it, each with a distinct role and tool. White and light gray background, navy outlines, teal and blue highlights, small orange accents. Add simplified Chinese poster text directly into the composition. Main title: “不是一个 Agent 什么都干”. Add four short role labels near the specialist figures: “证据收集”, “边界审计”, “切片实现”, “最终验收”. Add a smaller footer line: “父级协调，子代理执行”. Typography should be large, clean, and visually integrated like a modern magazine poster. No watermark.
'@)
                (New-PromptItem -Page 7 -Variant 'v1-text' -Prompt @'
Create a square Xiaohongshu editorial infographic poster showing a coupon service being built through four clear workflow stages: research, design, sliced delivery, and verification. White background, cool blue and teal system colors, orange checkpoint accents, practical and structured mood. Include simplified Chinese text directly in the image with high readability. Main title: “真正落地时怎么跑”. Add four large short step labels: “先调研”, “再设计”, “再拆切片”, “再逐片验证”. Add a smaller summary line: “不是一口气生成一大坨代码”. Keep the poster clean, balanced, and readable. No watermark.
'@)
                (New-PromptItem -Page 8 -Variant 'v1-text' -Prompt @'
Create a square governance-themed technology poster for Xiaohongshu, showing a strong orderly framework with gates, rails, checkpoints, and neatly separated delivery blocks. Style is flat editorial infographic, white background, navy structure lines, teal and blue flow elements, orange approval points. Integrate simplified Chinese text directly into the image. Main title: “这套方法最重要的约束”. Add five stacked Chinese principle lines in bold readable type: “先设计，后编码”, “先验证，后提交”, “每一步都可追溯”, “每个切片一个 commit”, “子代理不越界”. Make the typography elegant and structured like a high-end technology poster. No watermark.
'@)
                (New-PromptItem -Page 9 -Variant 'v1-text' -Prompt @'
Create a square optimistic closing poster for Xiaohongshu showing a small engineering team and an AI collaborator around an open-source workflow toolkit. Bright white background, calm navy and teal palette, small orange glow accents, practical and ready-to-use mood. Add simplified Chinese text directly in the poster. Main title: “谁适合用，去哪里拿”. Add two short audience lines: “适合想把 AI 纳入工程体系的团队”, “适合想把调研到验证串成闭环的开发者”. Add one clear Chinese line for the repository area: “开源仓库”. Reserve a neat visual block below it for a link-like area but do not render a full URL if the typography becomes unstable. Clean editorial poster style, no watermark.
'@)
            )
        }
        'v2-text' {
            return @(
                (New-PromptItem -Page 1 -Variant 'v2-text' -Prompt @'
Create a bold square Xiaohongshu cover poster with a large central AI figure and a dramatic organized workflow path behind it. Use cream white background, charcoal gray structure lines, vivid electric blue, teal, and orange-red accents. Strong focal point, social-media poster energy, lots of clean space. Integrate large simplified Chinese typography directly into the image. Main cover title: “我给 Copilot 配了一套研发工作流”. Secondary short line: “不是 Prompt，是完整流程”. Add one punchy short line near the bottom: “别再让 AI 上来就乱写代码”. Typography should be very large, bold, clean, modern, and easy to read. No English text except Copilot and Prompt, no watermark.
'@)
                (New-PromptItem -Page 2 -Variant 'v2-text' -Prompt @'
    Create an exact 1024x1024 square Xiaohongshu social-media poster with four dramatic AI coding failure moments around a central workspace. Cream background, dark charcoal outlines, bright orange-red warnings, electric blue and teal highlights. Strong contrast, visually punchy, but clean. Add large simplified Chinese title text: “这些 AI 编码翻车现场，你一定见过”. Render exactly four label cards only, one in each quadrant, with these exact simplified Chinese labels and positions: top-left “上来就写”, top-right “范围失控”, bottom-left “设计对不上”, bottom-right “测试就盲改”. Each label must appear exactly once. Do not repeat, duplicate, or add any extra Chinese label text. Keep the composition square, not portrait, not tall, not vertical. If the layout feels crowded, simplify the illustration instead of repeating text. The poster should feel instantly readable and highly shareable. No watermark.
'@)
                (New-PromptItem -Page 3 -Variant 'v2-text' -Prompt @'
Create a bold square conceptual poster for Xiaohongshu with two contrasting halves: a tiny prompt trying and failing to control a huge chaotic machine, versus a complete workflow calmly controlling the same machine. Cream background, dark graphite lines, bright blue and teal order, orange-red chaos. Add large simplified Chinese title: “真正的问题，不在 Prompt”. Add one short strong subtitle: “Prompt 只能解决点状问题”. Add one final short line: “系统复杂度，要靠工作流来管”. Typography should be large, bold, crisp, minimal, and poster-like. No watermark.
'@)
                (New-PromptItem -Page 4 -Variant 'v2-text' -Prompt @'
Create a bold square editorial card for Xiaohongshu showing four oversized modular blocks with strong icons: entry gate, process map, specialist bots, and document stack. Cream background, charcoal shadows, vivid blue and teal, warm orange-red highlights. Add large simplified Chinese title: “这套模板，只有 4 类核心资产”. Add four clean short labels on separate cards: “Prompt”, “Skill”, “Agent”, “Template”. Add one smaller Chinese line under the grid: “入口、流程、执行、输出模板”. Keep the text crisp and minimal, very readable, like a premium social-media infographic. No watermark.
'@)
                (New-PromptItem -Page 5 -Variant 'v2-text' -Prompt @'
Create an exact 1024x1024 square lifecycle poster for Xiaohongshu. Draw a single large clockwise circular path with exactly 12 evenly spaced stage nodes. Each node is a small rounded card with a distinct icon above and a short two-line label below. Cream background, charcoal single-ring path, bright blue and teal node cards, orange-red on three transition accent arrows. At the top of the image place the large bold title: "它把研发拆成了 12 个阶段". Below the title place one short subtitle: "每个阶段都有明确的输入和输出". The 12 nodes clockwise from top are, each with a unique icon and a two-line label: node 1 icon magnifier label "调研/发现问题", node 2 icon document-list label "需求/定义边界", node 3 icon speech-bubble label "澄清/对齐共识", node 4 icon folder-link label "证据/收集依据", node 5 icon lab-flask label "Spike/验证方案", node 6 icon blueprint label "设计/产出契约", node 7 icon roadmap label "计划/排定序列", node 8 icon puzzle-piece label "拆解/切分切片", node 9 icon checklist label "验证/规划测试", node 10 icon code-block label "执行/逐片实现", node 11 icon review-stamp label "评审/确认质量", node 12 icon archive-box label "维护/更新文档". The only Chinese text in the image is the title, subtitle, and the 12 two-line node labels exactly as listed. Do not add, repeat, or invent any other text. Keep the layout single-ring only, no inner rings, no spiral. Square composition, not portrait. No watermark.
'@)
                (New-PromptItem -Page 6 -Variant 'v2-text' -Prompt @'
Create an exact 1024x1024 square flat team-poster illustration for Xiaohongshu showing one orchestrator in the center and exactly four specialist characters around it. Cream background, charcoal shapes, saturated blue and teal, bright orange-red accents. Add strong simplified Chinese title text: "不是一个 Agent 什么都干". Label the center orchestrator figure with exactly the text "主代理". Render exactly four short bold role tags, each appearing exactly once and attached to one surrounding specialist only: top-left "审计边界", top-right "收集证据", bottom-left "实现切片", bottom-right "最终验收". The only Chinese text allowed in the entire image is: the title "不是一个 Agent 什么都干", the center label "主代理", the four role tags "审计边界" / "收集证据" / "实现切片" / "最终验收", and the footer "分工清楚，范围才不会失控". Do not generate any other Chinese characters. If in doubt, omit rather than invent. Keep the composition square, not portrait, not tall, not vertical. If the layout feels crowded, simplify the illustration instead of adding text. Make the Chinese typography big, clean, and integrated into the poster layout. No watermark.
'@)
                (New-PromptItem -Page 7 -Variant 'v2-text' -Prompt @'
Create an exact 1024x1024 square sequential social-media card for Xiaohongshu showing a coupon service moving through research, design, sliced delivery, and verification checkpoints. Cream background, dark gray linework, bright blue, teal, and vivid orange-red checkpoint accents. Add large simplified Chinese title: “真正落地时，它是这样跑的”. Add four short bold step labels: “先调研”, “再设计”, “再拆切片”, “再逐片验证”. Add one short statement line: “不会直接吐给你一大坨代码”. Keep the composition square, not portrait, not tall, not vertical. Strong composition, high readability, no watermark.
'@)
                (New-PromptItem -Page 8 -Variant 'v2-text' -Prompt @'
Create an exact 1024x1024 square flat team illustration for Xiaohongshu showing two or three engineer characters working within a disciplined, gate-checked workflow: one character reviewing a design document before touching a keyboard, and another holding a verified checklist before submitting work. Cream background, charcoal shapes, saturated blue and teal, bright orange-red accents. Flat character illustration style, matching the visual tone of a modern social-media engineering poster. Add large simplified Chinese title: "这套方法最值钱的，是这些约束". Add exactly two bold stacked principle lines: "先设计，后编码", "先验证，后提交". The only Chinese text allowed in the entire image is the title "这套方法最值钱的，是这些约束" and the two principle lines. Do not generate any other Chinese characters. Keep the composition square, not portrait, not tall, not vertical. Typography should be bold, minimal, and very readable. No watermark.
'@)
                (New-PromptItem -Page 9 -Variant 'v2-text' -Prompt @'
Create an exact 1024x1024 square closing poster for Xiaohongshu. Draw the lower half as a flat illustration: exactly three human figures and one small robot standing together, physically pushing open a large glowing double door with orange-red light blazing through the gap. Workflow document cards and code module blocks float gently around the door frame. Cream background, deep charcoal lines, bright blue and teal clothing, orange-red door glow. The upper half is reserved for text only — no illustration elements in the upper half. The only Chinese text allowed in the entire image is exactly these four lines, each appearing exactly once, stacked from top to bottom in the upper half: line 1 large bold title "谁适合用，去哪里拿", line 2 medium "想把 AI 纳入可控研发体系的人", line 3 medium "这套模板会很适合你", line 4 bold CTA directly above the bottom edge "开源仓库". Do not repeat, duplicate, rearrange, or add any other Chinese or English text. Keep the composition square, not portrait, not tall. No watermark.
'@)
            )
        }
        'all' {
            return @(
                @(Get-PromptSet -Name 'v1')
                @(Get-PromptSet -Name 'v2')
                @(Get-PromptSet -Name 'v1-text')
                @(Get-PromptSet -Name 'v2-text')
            ) | ForEach-Object { $_ }
        }
        default {
            throw "Unsupported set: $Name"
        }
    }
}

$items = @(Get-PromptSet -Name $Set)

if ($Pages -and $Pages.Count -gt 0) {
    $items = @($items | Where-Object { $Pages -contains $_.Page })
}

if (-not $items -or $items.Count -eq 0) {
    throw 'No prompts matched the selected set/pages.'
}

Write-Host "Repo root: $repoRoot"
Write-Host "Prompt set: $Set"
Write-Host "Style: $Style"
Write-Host "Selected pages: $((@($items.Page | Sort-Object -Unique) -join ', '))"
Write-Host "Output root: $outputRoot"

foreach ($item in $items) {
    $variantDir = Join-Path $outputRoot $item.Variant
    if (-not (Test-Path $variantDir)) {
        New-Item -ItemType Directory -Path $variantDir | Out-Null
    }

    $outputFile = Join-Path $variantDir $item.FileName

    $commandParts = @(
        '&',
        ('"{0}"' -f $generatorScript),
        '-Description',
        ('"{0}"' -f ($item.Prompt -replace '"', '`"')),
        '-Style',
        $Style,
        '-OutputFile',
        ('"{0}"' -f $outputFile)
    )

    if ($OptimizePrompt) {
        $commandParts += '-OptimizePrompt'
    }

    if ($ImageModel) {
        $commandParts += @('-ImageModel', ('"{0}"' -f $ImageModel))
    }

    $preview = $commandParts -join ' '
    Write-Host ''
    Write-Host ("[{0}] page {1} -> {2}" -f $item.Variant, $item.Page, $outputFile)

    if ($DryRun) {
        Write-Host $preview
        continue
    }

    $invokeArgs = @{
        Description = $item.Prompt
        Style = $Style
        OutputFile = $outputFile
    }

    if ($OptimizePrompt) {
        $invokeArgs.OptimizePrompt = $true
    }

    if ($ImageModel) {
        $invokeArgs.ImageModel = $ImageModel
    }

    & $generatorScript @invokeArgs
}

Write-Host ''
Write-Host 'Done.'