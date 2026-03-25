---
name: dispatching-parallel-agents
description: 'Use when 2 or more independent investigations or worker tasks can run safely without shared files, branch state, or slice-order dependencies. Keywords: parallel agents, subagent, independent task, coordinator.'
argument-hint: 'Targets to parallelize, e.g.: 3 independent verification failures, one evidence sweep plus one design delta, two unrelated review tasks'
user-invocable: true
---

# Dispatching Parallel Agents

## When to Use

- Two or more tasks are independent enough that progress on one does not need the result of another
- The tasks touch different files, documents, or verification targets
- The parent agent can stay in a coordinator role and merge results afterward

## When Not to Use

- Ordered slice execution under one approved plan; keep one active slice at a time
- Tasks modify the same files, branch state, or worktree
- One investigation exists only to explain another

## Procedure

1. Divide the work into independent domains and name the exact boundary of each domain.
2. For each domain, decide whether a custom agent already fits better than the default agent: `Evidence Scout`, `Design Delta Drafter`, `Slice Boundary Auditor`, `Verification Gate Runner`, or `Explore`.
3. Pass each subagent only the files, scope, expected output, and constraints it needs. Do not rely on the parent conversation history.
4. If the work is write-capable, make sure each agent owns a non-overlapping target. If that cannot be guaranteed, do not parallelize it.
5. Run the agents in parallel only after confirming there is no shared ordered dependency.
6. Review each result before integrating it back into the parent flow.
7. Resolve conflicts, then run the narrowest shared verification that proves the combined result still holds.

## Output Guidance

- List the parallel domains, assigned subagent, expected artifact, and the final reconciliation step.
- Say explicitly when parallelization is rejected because slice ordering or shared state makes it unsafe.

## References

- [implementation execution workflow](../implementation-execution-workflow/SKILL.md)
