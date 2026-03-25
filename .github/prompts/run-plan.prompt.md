---
name: "Run Plan"
description: 'Use when running an approved multi-slice implementation plan end to end as a one-shot execution request. Keywords: run plan, approved plan, multi-slice plan, execution log, worktree, per-slice commit.'
argument-hint: 'Full plan, e.g.: 20260320_p0-implementation-checklist.md full plan'
agent: "agent"
---

Run one already approved multi-slice implementation plan end to end.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [implementation execution module](../skills/execution-workflow/modules/implementation.md).
- Read the implementation plan, breakdown, or stage task list that defines the full ordered slice list.
- Read the relevant live design documents under `docs/design/` and [outstanding items](../../docs/status/outstanding-items.md) when closure items exist.
- Use [worktrees module](../skills/execution-workflow/modules/worktrees.md) when establishing the isolated branch and worktree for the plan run.
- Prefer a dedicated plan branch and sibling worktree before slice execution starts.
- Create a plan-local execution log under `docs/plans/` using the governing plan filename plus `_log.md` before the first slice starts.
- Keep the invoking agent as coordinator only. Prefer `Slice Boundary Auditor` for per-slice readiness checks, `Delivery Slice Executor` for per-slice implementation, and `Verification Gate Runner` for separate bounded verification or final acceptance.
- Before each slice delegation, use the `Slice Boundary Auditor` custom agent when the slice boundary, prerequisite set, or verification gate is not already explicit in the current run.
- If any slice changes code behavior and a practical automated harness exists, use [tdd module](../skills/execution-workflow/modules/tdd.md) inside that slice boundary instead of implementation-first editing.
- If a slice or final acceptance fails with unexpected behavior, switch to [debugging module](../skills/execution-workflow/modules/debugging.md) before attempting more fixes.
- If the plan run surfaces multiple independent investigations or non-overlapping support tasks, use [parallel-agents module](../skills/execution-workflow/modules/parallel-agents.md) for those support tasks. Do not parallelize ordered slice implementation.
- Execute slices strictly in plan order. For each slice, require successful verification, have the slice executor append the current slice result to the plan log, and create exactly one commit before moving to the next slice.
- If any slice is blocked, append the blocker to the plan log, record it in the correct active document, and stop the plan.
- After all slices pass, run the plan-level acceptance chain and merge the plan branch back to the main branch without squashing the per-slice commits unless the user explicitly requests a different strategy.

Expected output:

- Complete one approved multi-slice plan through coordinated slice execution, per-slice commits, plan-level verification, and merge-back.
- If the plan cannot be completed safely, leave an explicit blocker record and explain where execution stopped.
