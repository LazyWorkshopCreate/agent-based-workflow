---
name: breakdown-feature-implementation
description: 'Use when splitting scope into executable implementation slices. Keywords: implementation breakdown, delivery slices, task decomposition.'
argument-hint: 'Target to break down, e.g.: write tranche, admin queries, report catalog implementation'
user-invocable: true
---

# Breakdown Feature Implementation

## When to Use

- Requirements and design are stable enough to plan executable slices
- One service or capability family needs to be split into reviewable implementation increments
- The next step is to define target projects, verification path, and sequencing

## Preconditions

- The owning service and scope are already clarified
- Relevant design documents exist or have just been updated
- Any major evidence gap has already been isolated as a closure item or spike task

## Procedure

1. Confirm the target service, capability family, and live design inputs.
2. Map the work to actual repository targets and affected `docs/` files.
3. Split the work into the smallest slices that can be reviewed and verified independently.
4. For each slice, write the goal, prerequisites, touched files or projects, active docs to sync, first verification action, explicit pass signal, and done criteria.
5. Define commit boundaries explicitly: each completed slice should end with its own commit after the slice verification action passes, unless the user asks for a different commit strategy.
6. Make the local verification path explicit, starting with the narrowest primary gate. Do not assume a pre-existing test harness if the repository does not already contain one for that slice.
7. If a slice changes code behavior and a practical automated harness exists, call out the expected failing-first verification asset or test-first step instead of implementation-first sequencing.
8. Separate implementation work from deferred gaps, external dependencies, and manual follow-up.
9. If the slice is too large to start safely, reduce it again until the first implementation step becomes unambiguous.

## Output Guidance

- Use `docs/templates/FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md` for the slice index.
- Use `docs/templates/STAGE_DELIVERY_TASK_LIST_TEMPLATE.md` for phase or tranche task lists when the work spans multiple execution steps.
- Include a slice commit policy that states one completed slice per commit and blocks unfinished slice spillover into the next commit.
- Include the expected pass signal for each slice, such as the intended test result, build outcome, or runtime probe signal.
- Make active-doc sync explicit whenever the slice changes live behavior, contract details, or closure items.
- Keep verification inside the slice breakdown by default; add a standalone test breakdown only when tenant isolation risk is high, cross-service verification is required, or the verification matrix becomes too large for the slice plan.
