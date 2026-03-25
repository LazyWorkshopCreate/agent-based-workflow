---
name: "Break Down Implementation"
description: 'Use when producing a one-shot implementation slice breakdown for a specific scope. Keywords: implementation breakdown, delivery slices, task decomposition.'
argument-hint: 'Target to break down, e.g.: stocktake write tranche, admin workstation queries, report catalog implementation'
agent: "agent"
---

Break one capability or service scope into executable implementation slices.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [breakdown feature implementation](../skills/breakdown-feature-implementation/SKILL.md).
- Use [Plan Implementation](./plan-service-implementation.prompt.md) first if the work is still only defined at phase or tranche level and the slice boundaries do not exist yet.
- Read the relevant clarified requirement, service design, API contract, plan, and status documents first.
- Map the work to actual repository targets and affected `docs/` files.
- Split the work into the smallest slices that can be reviewed and verified independently.
- For each slice, make the goal, prerequisites, touched files or projects, active docs to sync, first verification action, explicit pass signal, and done criteria explicit.
- Do not assume a dedicated test project or existing harness if the repository does not already contain one for that slice.
- Keep verification inside the slice plan by default. Break it out into a standalone test plan only when the shared rule with [Break Down Verification](./breakdown-test-and-acceptance.prompt.md) says a standalone verification artifact is warranted.
- When a slice changes code behavior and a practical harness exists, note the failing-first verification asset or test-first step rather than assuming implementation-first sequencing.
- Separate executable work from deferred gaps and manual follow-up.

Expected output:

- Produce or update an implementation-slice index using `docs/templates/FEATURE_IMPLEMENTATION_BREAKDOWN_TEMPLATE.md`.
- If the work spans multiple execution steps, add or update a phase task list using `docs/templates/STAGE_DELIVERY_TASK_LIST_TEMPLATE.md`.
