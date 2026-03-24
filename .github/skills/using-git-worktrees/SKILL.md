---
name: using-git-worktrees
description: 'Use when implementation or plan execution should run in an isolated branch and worktree instead of the current workspace. Keywords: worktree, isolated workspace, branch isolation, plan execution, execution setup.'
argument-hint: 'Target to isolate, e.g.: run full plan, start slice execution, prepare isolated branch for change'
user-invocable: true
---

# Using Git Worktrees

## When to Use

- A slice or plan should run without disturbing the current workspace state
- The work needs a dedicated branch and repeatable execution location
- A parent coordinator wants a clean baseline before implementation begins

## When Not to Use

- The task is read-only and no branch or workspace mutation will occur
- The environment cannot access or edit the proposed worktree path and the user has not approved a fallback

## Procedure

1. Confirm the repository root, current branch, and the branch name needed for the isolated work.
2. Prefer a sibling worktree directory outside the repository root, using an existing `<repo-parent>/.worktrees/` location when available.
3. If the user explicitly requests a repo-local worktree directory, verify that location is ignored before creating the worktree.
4. Create the worktree on the target branch and confirm the parent workspace can still inspect or edit it. If not, ask the user to add the worktree as a workspace folder or agree to a branch-only fallback.
5. Run the smallest setup and baseline verification needed to prove the worktree is usable for the intended task.
6. Report the worktree path, branch, and baseline result before implementation starts.

## Output Guidance

- State the chosen path convention and why it was selected.
- Report the branch, worktree path, baseline verification commands, and any environment limitations.
- If the worktree cannot be used safely, state the approved fallback instead of improvising a new convention.

## References

- [implementation execution workflow](../implementation-execution-workflow/SKILL.md)
