---
name: implementation-execution-workflow
description: 'Use when an approved delivery slice or approved multi-slice plan already exists and the next step is coordinated execution rather than more design or planning. Keywords: approved slice, approved plan, coordinated execution, implementation execution, worktree.'
argument-hint: 'Plan doc, slice, or full plan, e.g.: implementation-checklist.md slice 1, implementation-checklist.md full plan'
user-invocable: true
---

# Implementation Execution Workflow

## When to Use

- A live implementation plan, breakdown, or stage task list already defines the slice boundary
- A multi-slice plan is approved and should now be executed end to end under one coordinated run
- Design, contracts, and evidence are stable enough to code safely
- The next step is to execute one approved slice or one approved multi-slice plan end to end: code, tests, documentation sync, verification, and per-slice commits

## When Not to Use

- Scope, evidence, or service ownership are still unclear; use `service-delivery-workflow` first
- The work still needs to be split into executable slices; use `breakdown-feature-implementation`
- The main gap is verification design rather than code execution; use `breakdown-test`
- Only a single API contract needs definition; use `api-contract-workflow`

## Operating Modes

- Single-slice mode: execute exactly one approved slice through implementation, verification, documentation sync, and one commit
- Plan mode: coordinate a full approved plan that already contains ordered slices; keep the parent agent in a coordinator role and delegate each slice to the custom [Delivery Slice Executor](../../agents/delivery-slice-executor.agent.md) subagent

## Plan-Mode Defaults

- Prefer a dedicated execution branch per plan, for example `plan/20260320-p0`
- Prefer a dedicated sibling worktree outside the main working tree, for example `<repo-parent>/.worktrees/<plan-id>`
- Prefer the local `using-git-worktrees` skill when setting up the dedicated branch and worktree so path selection and baseline checks stay consistent.
- Prefer a plan-local execution log under `docs/plans/` with the same base name as the governing plan plus `_log`, for example `docs/plans/20260320_implementation-checklist_log.md`
- Keep the execution log adjacent to the governing plan so reviewers can trace plan intent and execution history together
- If the environment cannot reliably edit or search the dedicated worktree, ask the user to add that worktree as a workspace folder or fall back to branch-only execution in the current workspace before coding starts

## Delegation Defaults

- If the current run needs an isolated branch or workspace and none is active yet, use `using-git-worktrees` before execution instead of improvising path conventions.
- Prefer the [Slice Boundary Auditor](../../agents/slice-boundary-auditor.agent.md) subagent before execution when a slice boundary, prerequisite set, or verification gate is not already explicit in the governing artifact or current run state.
- When delegating a slice to the [Delivery Slice Executor](../../agents/delivery-slice-executor.agent.md), pass an explicit bounded execution profile unless the user already supplied one.
- Prefer the [Verification Gate Runner](../../agents/verification-gate-runner.agent.md) subagent for separate bounded verification passes or plan-level acceptance instead of raw parent-side command execution.
- If execution hits failing tests, runtime regressions, or unexpected behavior, switch to `systematic-debugging` before attempting more code changes.
- If the current run surfaces multiple independent investigations or non-overlapping worker tasks, use `dispatching-parallel-agents` to keep the parent as coordinator; do not parallelize ordered slice implementation in the same plan.
- When the slice is a code-focused feature or bugfix and a practical automated harness exists, prefer `test-driven-development` inside the slice boundary instead of implementation-first editing.

## Procedure

1. Identify the execution source of truth: the approved implementation breakdown, stage task list, or explicit user instruction that defines the current slice or the full plan.
2. Determine the execution mode.
   - If the input defines exactly one approved slice, use single-slice mode.
   - If the input defines an ordered multi-slice plan, use plan mode.
   - If the plan exists only at phase or tranche level and the slice boundary is still ambiguous, stop and use `breakdown-feature-implementation` first.
3. In plan mode, establish plan runtime state before any code changes.
   - Create the plan branch and dedicated worktree when practical, using `using-git-worktrees` when the path or baseline still needs to be established.
   - Create the plan-local execution log under `docs/plans/` with the governing plan filename plus `_log.md`.
   - Keep the parent agent responsible for coordination, log file lifecycle, branch or worktree management, and merge-back.
4. Read the live baseline first:
   - the governing implementation plan or breakdown document
   - the relevant design files under `docs/design/`
   - `docs/status/outstanding-items.md` when closure items already exist
5. Select exactly one active delivery slice at a time. Confirm its prerequisites, target files or projects, verification action, done criteria before editing code.
   - When readiness is unclear, audit the slice first with the [Slice Boundary Auditor](../../agents/slice-boundary-auditor.agent.md) subagent.
6. Delegate slice execution whenever possible.
   - In plan mode, prefer the [Slice Boundary Auditor](../../agents/slice-boundary-auditor.agent.md) subagent before implementation when the slice has not yet been audited in the current run.
   - In plan mode, invoke the [Delivery Slice Executor](../../agents/delivery-slice-executor.agent.md) custom agent once per slice.
   - Pass the exact slice id, governing plan path, relevant design docs, branch or worktree path, the plan log path, and the required commit message pattern.
   - Keep the parent agent out of direct slice implementation unless subagent execution is unavailable or explicitly disallowed.
   - If the current run exposes multiple independent read-only investigations or non-overlapping worker tasks, use `dispatching-parallel-agents` to coordinate those support tasks. Do not parallelize ordered slice implementation inside the same plan.
7. Keep the change set inside the approved slice boundary. Update only the code, tests, and active documents required to complete that slice cleanly.
8. Run the slice verification action first, then any additional build or test checks needed to prove the slice is reviewable on its own.
   - When verification should stay separate from implementation, prefer the [Verification Gate Runner](../../agents/verification-gate-runner.agent.md) subagent over raw parent-side command execution.
   - If verification fails or runtime behavior is unexpected, stop speculative fixes and use `systematic-debugging` before making more changes.
   - When the slice changes code behavior and a practical automated harness exists, prefer the smallest failing-first verification asset before wider verification.
9. If verification succeeds, create exactly one commit for the completed slice.
   - In plan mode, have the slice executor append the current slice result to the plan log before creating the slice commit so the log update and slice change set remain in the same commit.
   - Do not start the next slice before the current slice is verified, logged, and committed.
10. If verification fails or the slice is blocked by a design, evidence, or environment gap, stop execution, append the blocker to the plan log when one exists, record the blocker in the relevant design document or `docs/status/outstanding-items.md`, and do not spill unfinished slice work into the next commit.
11. After all slices in plan mode are complete, run the plan-level acceptance chain defined by the governing plan.
    - Prefer the [Verification Gate Runner](../../agents/verification-gate-runner.agent.md) subagent for the final bounded acceptance pass.
12. If the plan-level verification succeeds and the work ran on a dedicated branch or worktree, merge that branch back to the main branch without squashing the per-slice commits unless the user explicitly requests a different merge strategy.
13. If the final merge or acceptance verification fails, stop and record the blocker in the plan log and the correct active document rather than forcing a partial merge.

## Execution Rules

- One active slice at a time.
- One completed slice per commit unless the user explicitly requests a different commit strategy.
- In plan mode, the parent agent is a coordinator only: plan setup, subagent invocation, log file lifecycle, and branch or worktree merge-back stay with the parent.
- Verification evidence must be fresh before claiming a slice or plan is complete.
- Prefer the [Slice Boundary Auditor](../../agents/slice-boundary-auditor.agent.md) subagent before risky slice execution when boundary, prerequisite, or verification readiness is not already explicit.
- In plan mode, each slice should be executed by the [Delivery Slice Executor](../../agents/delivery-slice-executor.agent.md) subagent whenever that asset is available.
- Prefer the [Verification Gate Runner](../../agents/verification-gate-runner.agent.md) subagent for independent bounded verification or plan-level acceptance rather than raw parent-side execution.
- Do not parallelize ordered slice implementation inside one approved plan; only parallelize independent support work that does not share files, branch state, or runtime ownership.
- Do not widen scope just because adjacent code is nearby; update the plan first if the slice boundary is no longer valid.
- Use the live English design set as the contract source; do not hide implementation decisions in code without updating the active docs.
- Keep execution logs append-only under `docs/plans/` and derive the log filename from the governing plan filename by appending `_log` before `.md`.
- Prefer worktree-first execution for full-plan runs; fall back to the current workspace only when environment limitations prevent reliable worktree access.
- Prefer the local `using-git-worktrees` skill when creating isolated execution workspaces so setup and baseline expectations stay consistent.

## Deliverable Order

1. Plan or slice scope confirmation, plus optional slice-boundary audit when readiness is unclear
2. Branch or worktree and log setup when plan mode applies
3. Per-slice subagent execution, verification, log append, and one commit
4. Final plan-level verification and merge-back, or explicit blocker record

## References

- [systematic debugging](../systematic-debugging/SKILL.md)
- [dispatching parallel agents](../dispatching-parallel-agents/SKILL.md)
- [using git worktrees](../using-git-worktrees/SKILL.md)
- [test-driven development](../test-driven-development/SKILL.md)
