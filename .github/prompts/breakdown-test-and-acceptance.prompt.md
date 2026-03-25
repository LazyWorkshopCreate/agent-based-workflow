---
name: "Break Down Verification"
description: 'Use when producing a one-shot verification or acceptance breakdown for a specific scope. Keywords: test breakdown, acceptance, integration test, tenant isolation.'
argument-hint: 'Target to verify, e.g.: query endpoints, write workflows, gateway tenant enforcement'
agent: "agent"
---

Break down test and acceptance coverage for one project scope.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [test breakdown module](../skills/planning-workflow/modules/test-breakdown.md).
- Read the relevant live design, plan, and status documents first.
- Identify the highest-risk axes: tenant isolation, authorization, validation, error behavior, transaction behavior, gateway propagation, and critical output fields.
- Produce a standalone test breakdown only when the shared decision rule with [Break Down Implementation](./breakdown-feature-implementation.prompt.md) says tenant isolation risk is high, cross-service verification is required, or the scope needs more than about 10 distinct verification scenarios.
- Otherwise, fold verification back into the current implementation breakdown or stage task list instead of creating a second planning artifact.
- Break coverage into layers: unit or component checks, integration checks, end-to-end checks, and manual acceptance items.
- For each layer, specify target behavior, setup needs, and the passing signal.
- Distinguish automatable checks, manual follow-up, and design gaps that must be pushed back into live docs.
- Prefer updating the current delivery-plan document set instead of creating a disconnected parallel test document unless a standalone test plan is clearly warranted.

Expected output:

- Use `docs/templates/TEST_BREAKDOWN_TEMPLATE.md` when a standalone test and acceptance document is appropriate.
- Otherwise, fold the verification plan back into the existing implementation-breakdown or phase task-list documents.
