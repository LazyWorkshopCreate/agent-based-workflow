---
name: "Run E2E Acceptance"
description: 'Use when running a complete end-to-end test and acceptance verification pass for a project, plan, or delivery tranche. Keywords: E2E, end-to-end, acceptance, test suite, verification, test run, acceptance gate.'
argument-hint: 'Scope, e.g.: full project, plan/20260320-p0, user-management service, checkout flow'
agent: "agent"
---

Run end-to-end testing and acceptance verification for the specified scope.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read [E2E acceptance module](../skills/execution-workflow/modules/e2e-acceptance.md).
- Execute all six phases: infrastructure discovery, environment validation, test suite execution, result analysis and failure triage, auto-remediation loop, and acceptance decision.
- Discover and use the project's existing test infrastructure — do not invent custom runner commands when standard ones exist.
- Apply explicit timeouts to every test layer execution.
- Classify every failure (real bug, flaky, environment, test defect, unknown) with evidence before attempting remediation.
- Limit automatic remediation to test defects, environment fixes, and flaky re-runs. Do not auto-fix production code during acceptance.
- Produce a structured acceptance report with the final decision: accepted, conditionally-accepted, rejected, or blocked.

Expected output:

- Structured acceptance report covering test infrastructure, environment status, execution summary, failure triage, remediation log, and acceptance decision.
