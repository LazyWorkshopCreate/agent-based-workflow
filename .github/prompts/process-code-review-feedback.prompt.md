---
name: "Process Review Feedback"
description: 'Use when code review comments or requested changes need to be verified, classified, and answered before editing or reworking a change. Keywords: review feedback, review comments, requested changes, respond to review.'
argument-hint: 'Feedback target, e.g.: current PR comments, slice feedback for slice 3, review notes for auth change'
agent: "agent"
---

Process one batch of review feedback before making further changes.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read the relevant diff, changed files, design docs, plan artifact, or review comments that define the feedback.
- Restate each feedback item in concrete terms before deciding what to do.
- If any item is unclear, ask a targeted clarification question instead of partially implementing the rest.
- Verify each item against current codebase reality, repository rules, active design, and existing verification evidence.
- Classify each item as `accept`, `needs-clarification`, or `push-back`, and explain the technical reason.
- Do not use performative agreement. Respond with technical acknowledgment, direct action, or a reasoned push-back.
- Treat external reviewer feedback as suggestions to evaluate, not assumptions to obey blindly.
- If the user explicitly asked for implementation as part of the review response, apply accepted fixes one item at a time and keep verification evidence fresh.
- If an accepted fix exposes unexpected behavior or a failing verification path, switch to [debugging module](../skills/execution-workflow/modules/debugging.md) before making additional speculative edits.
- If the feedback implies a wider design or evidence gap, say so explicitly and point to the correct active document rather than hiding the issue in code.

Expected output:

- A feedback ledger listing each item, its classification, technical reasoning, and next action.
- Targeted clarification questions for unresolved items.
- If implementation was explicitly requested and completed, the changed files and fresh verification evidence.
