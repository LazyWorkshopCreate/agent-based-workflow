---
name: "Run Slice"
description: 'Use when running one approved delivery slice end to end as a one-shot execution request. Keywords: run slice, approved slice, slice commit, execution.'
argument-hint: 'Plan document or slice, e.g.: implementation-checklist.md slice 1, query tranche slice 5'
agent: "agent"
---

Run one already approved delivery slice end to end.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [implementation execution module](../skills/execution-workflow/modules/implementation.md).
- When the slice needs an isolated workspace or dedicated execution branch, use [worktrees module](../skills/execution-workflow/modules/worktrees.md) before editing.
- When the slice changes code behavior and a practical automated harness exists, use [tdd module](../skills/execution-workflow/modules/tdd.md) for the smallest failing-first verification asset inside the slice boundary.
- Read the implementation plan, breakdown, or stage task list that defines the current slice.
- Read the relevant live design documents under `docs/design/` and [outstanding items](../../docs/status/outstanding-items.md) when closure items exist.
- When the slice boundary, prerequisite set, or verification gate is not already explicit, audit the slice first with the `Slice Boundary Auditor` custom agent.
- Keep the invoking agent in a coordinator role whenever possible. Prefer `Slice Boundary Auditor` for readiness checks, `Delivery Slice Executor` for implementation, and `Verification Gate Runner` for any separate bounded verification pass.
- If verification fails or runtime behavior is unexpected, switch to [debugging module](../skills/execution-workflow/modules/debugging.md) before attempting more fixes.
- If the run exposes multiple independent investigations or non-overlapping worker tasks, use [parallel-agents module](../skills/execution-workflow/modules/parallel-agents.md) for those support tasks. Do not parallelize ordered slice implementation.
- When a plan log path is provided, have the slice executor append the current slice result to that log before creating the slice commit.
- Execute exactly one approved slice. Do not widen scope into adjacent slices unless the user explicitly changes the plan.
- Implement the required code changes, add or update the slice verification assets, and sync any active docs that must change alongside the code.
- Run the slice verification action first, then any additional build or test checks needed to prove the slice is reviewable on its own.
- Create exactly one commit for the completed slice after verification passes.
- If the slice is blocked by a design, evidence, or verification gap, stop and record the blocker in the correct active document instead of continuing into the next slice.

Expected output:

- Complete one approved delivery slice through code, verification, documentation sync, and a single-slice commit.
- If the slice cannot be completed safely, leave an explicit blocker record and explain what prevented execution.
