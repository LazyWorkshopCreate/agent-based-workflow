# Stage Delivery Task List Template

Use this template when execution spans multiple gated stages. Pair it with `IMPLEMENTATION_PLAN_TEMPLATE.md` when a higher-level tranche or phase cover document is also needed.

## Stage Overview

- Stage name:
- Goal:
- Related design or plan docs:

## Pre-Start Closure

- project or directory assumptions:
- runtime entry:
- verification entry:
- dependency wiring:
- known blockers:

## Task Table

| Task | Goal | Target files or projects | First verification action | Done criteria | Notes |
| --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |

## Commit Policy

- if the stage is executed through multiple delivery slices, each completed slice must be committed separately before the next slice starts
- do not commit a slice until its listed verification action passes
- record blockers in active docs rather than mixing unfinished slice work into the next commit

## Integration And Manual Checks

- integration checks:
- manual verification items:
- follow-up gaps:

## Completion Standard

1. The stage goal is achievable without hidden assumptions.
2. Each task has a target location and an explicit verification action.
3. Remaining blockers are listed instead of implied.
4. The next stage can start without reopening already closed assumptions.
5. If the stage is split into multiple delivery slices, the commit boundaries are explicit and follow one completed slice per commit.
