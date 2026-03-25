# E2E Testing and Acceptance

## When to Use

- An implementation plan, delivery tranche, or standalone verification plan requires full end-to-end test execution and acceptance gating
- The project has an existing automated test suite (unit, integration, E2E, or acceptance) and the next step is to run, analyze, triage, and gate results
- Post-implementation acceptance verification needs to go beyond the narrowest bounded check run by the Verification Gate Runner
- A CI-like acceptance pipeline needs to be reproduced locally for debugging or pre-push confidence

## When Not to Use

- Verification coverage has not been planned yet; use `planning-workflow` (`test-breakdown.md`) first to define layers and scenarios
- The task is a single slice's narrow verification action; use the [Verification Gate Runner](../../../agents/verification-gate-runner.agent.md) subagent directly from `implementation.md`
- The current need is writing a new failing test before changing code; use `tdd.md`
- The root cause of a known failure is the focus; use `debugging.md`

## Procedure

### Phase 1 — Infrastructure Discovery

1. Scan the repository for test infrastructure signals. Collect and record:
   - Test frameworks and runners: config files (`jest.config.*`, `vitest.config.*`, `pytest.ini`, `pyproject.toml [tool.pytest]`, `*.csproj` with test SDK, `playwright.config.*`, `cypress.config.*`, etc.)
   - Test script entries: `package.json` scripts (`test`, `test:e2e`, `test:integration`, `test:acceptance`), `Makefile` targets, `Taskfile`, CI workflow steps
   - Test directories: `tests/`, `__tests__/`, `test/`, `e2e/`, `specs/`, `cypress/`, `playwright/`
   - Environment setup files: `.env.test`, `docker-compose.test.yml`, seed scripts, fixture loaders
   - CI pipeline definitions: `.github/workflows/`, `.gitlab-ci.yml`, `azure-pipelines.yml`, `Jenkinsfile`
2. Build a test-infrastructure inventory listing framework, runner command, config path, approximate scope, and estimated run time when available.
3. If no automated test infrastructure is found, stop and report the gap. Recommend creating a minimal harness aligned with the project's tech stack before proceeding.

### Phase 2 — Environment Validation

4. Before running tests, verify the execution environment:
   - Required dependencies are installed (run the project's install or restore command if needed).
   - Runtime prerequisites are satisfied: databases, message brokers, external services, containers. If `docker-compose.test.yml` or similar exists, start it.
   - Environment variables for the test profile are set (`.env.test`, test-specific config sections).
   - Check for port conflicts or stale processes that could cause false failures.
5. If any prerequisite is missing and cannot be satisfied automatically, record the blocker and stop. Do not run tests against an incomplete environment.

### Phase 3 — Test Suite Execution

6. Execute the test suites in dependency order. Recommended layer sequence:
   1. **Lint and static analysis** — fastest feedback, catches syntax and style issues.
   2. **Unit and component tests** — isolated checks, no external dependencies.
   3. **Integration tests** — service-to-service, database, or API-level checks.
   4. **E2E and acceptance tests** — full workflow paths, browser or API-driven scenarios.
7. For each layer:
   - Use the project's standard runner command. Do not construct custom runner invocations unless the standard command is broken.
   - Apply an explicit timeout per layer. Default ceiling: 5 minutes for unit, 10 minutes for integration, 15 minutes for E2E. Adjust based on discovered CI config or user instruction.
   - Capture structured output when available (JUnit XML, JSON reporter, TAP). Fall back to raw stdout/stderr parsing.
   - If a layer is fully blocked (e.g., no E2E tests exist), skip it and note the gap rather than fabricating coverage.
8. Record pass count, fail count, skip count, and wall time for each layer.

### Phase 3a — VS Code Built-in Browser Verification (When Available)

When the VS Code built-in browser tools are available (`open_browser_page`, `read_page`, `click_element`, `type_in_page`, `screenshot_page`, `navigate_page`, `hover_element`, `handle_dialog`, `run_playwright_code`), use them for interactive E2E verification of web applications. This is especially valuable when:

- The project has no existing E2E test suite but has a running web frontend
- Acceptance criteria describe user-facing workflows that need visual or interaction-based verification
- Automated test results need supplemental manual-path confirmation

**Browser verification procedure:**

1. If the application is not already running, start the dev server as a background process (e.g., `npm run dev`, `dotnet run`). Record the local URL.
2. Open the application in the VS Code built-in browser via `open_browser_page` with the local URL.
3. Use `read_page` to capture the current page state (DOM snapshot with element references). Prefer `read_page` over `screenshot_page` for actionable information — use screenshots only for visual layout verification or evidence capture.
4. For each acceptance scenario to verify:
   - Navigate to the starting page via `navigate_page` if needed.
   - Interact with the page using `click_element`, `type_in_page`, `hover_element`, and `handle_dialog` as the scenario requires — use element references returned by `read_page` or Playwright selectors.
   - After each interaction, use `read_page` to verify the page state matches the expected outcome.
   - Capture a `screenshot_page` as evidence when a scenario reaches its acceptance checkpoint.
   - Record pass or fail against the acceptance criteria.
5. For complex interaction sequences or assertions that simple tools cannot express, use `run_playwright_code` with concise, single-purpose code snippets. Access the DOM only via the provided `page` object (e.g., `return page.evaluate(() => document.title)`). Do not use `run_playwright_code` as a first resort — prefer the dedicated browser tools.
6. If a dialog (alert, confirm, prompt, file chooser) appears during verification, handle it via `handle_dialog` before continuing.
7. After all browser scenarios are complete, stop the dev server if it was started in step 1.

**Integration with automated results:** Browser verification results are recorded alongside automated test results in Phase 4. Classify browser-detected failures using the same categories (real bug, flaky, environment, test defect, unknown). Include screenshot evidence paths in the failure triage table.

### Phase 4 — Result Analysis and Failure Triage

9. For each failing test, collect:
   - Test name and file location
   - Error message and stack trace
   - Assertion that failed (expected vs. actual)
10. Classify each failure into one of these categories:
    - **Real bug**: A genuine code defect that causes incorrect behavior. Evidence: assertion fails on a behavior defined in design or requirements.
    - **Flaky**: Passes on re-run or fails non-deterministically. Evidence: intermittent timing, race condition, order-dependent state.
    - **Environment**: Fails due to missing service, wrong config, or port conflict. Evidence: connection refused, timeout to external resource, missing env var.
    - **Test defect**: The test itself is broken — wrong assertion, stale fixture, outdated selector, or incompatible with current code. Evidence: test references removed code, uses hardcoded values that changed, or assertion logic is incorrect.
    - **Unknown**: Cannot classify without deeper investigation.
11. Prioritize failures: real bugs first, then test defects, then environment, then flaky.

### Phase 5 — Auto-Remediation Loop

12. For each failure classified as **test defect** or **environment**:
    - Attempt a targeted fix: update the assertion, fixture, selector, config, or environment setup.
    - Re-run only the affected test(s) to confirm the fix. Do not re-run the full suite for individual fixes.
    - If the fix succeeds, record the change and move to the next failure.
    - If the fix fails after one attempt, reclassify the failure as **unknown** and do not attempt further auto-remediation.
13. For failures classified as **flaky**:
    - Re-run the failing test up to 2 additional times.
    - If it passes on re-run, mark it as flaky-passed and note it for follow-up.
    - If it fails consistently, reclassify as **real bug** or **unknown**.
14. For failures classified as **real bug**:
    - Do not auto-fix production code during the acceptance run. Record the failure with full diagnostic detail for the caller.
    - When the failure is clearly tied to a delivery slice that was just implemented, add a `debugging.md` referral so the caller can switch workflows.
15. Limit the total remediation loop to 3 iterations on the full suite. If new failures appear after fixes, stop and report the instability.

### Phase 6 — Acceptance Decision

16. After all remediation attempts are exhausted, compute the final acceptance result:
    - **Accepted**: All tests pass or all remaining failures are flaky-passed with documented follow-up.
    - **Conditionally accepted**: All real-bug failures are in out-of-scope areas (not covered by the current plan or slice) and are documented as known issues. Requires explicit caller approval.
    - **Rejected**: One or more real-bug failures exist in the scope of the current plan or slice.
    - **Blocked**: Environment or infrastructure issues prevent a meaningful test run.
17. Produce the acceptance report (see Output Guidance).

## Delegation Defaults

- Prefer the [E2E Acceptance Runner](../../../agents/e2e-acceptance-runner.agent.md) subagent to execute the full acceptance pipeline (infrastructure discovery, environment validation, multi-layer test execution, failure triage, auto-remediation, and acceptance decision) as a bounded worker step.
- The E2E Acceptance Runner internally delegates to the [Verification Gate Runner](../../../agents/verification-gate-runner.agent.md) subagent for individual layer execution when isolation between layers is important or when timeout-safe bounded execution is needed.
- If a real-bug failure needs root-cause analysis, delegate to `debugging.md` rather than attempting speculative fixes during the acceptance run.
- If the caller is `implementation.md` in plan mode, return the acceptance result to the parent coordinator for plan-log update and merge-back decision.

## Output Guidance

Produce an acceptance report with these sections:

```
## Test Infrastructure
- Framework(s): <discovered frameworks and versions>
- Runner command(s): <commands used>
- Config path(s): <config files found>

## Environment Status
- Prerequisites: <satisfied | partially satisfied | blocked>
- Blockers: <list or none>

## Execution Summary
| Layer | Total | Passed | Failed | Skipped | Time |
|-------|-------|--------|--------|---------|------|
| Lint  |       |        |        |         |      |
| Unit  |       |        |        |         |      |
| Integration |  |       |        |         |      |
| E2E   |       |        |        |         |      |
| Browser (interactive) | | |   |         |      |

## Failure Triage
| # | Test | File | Category | Detail | Remediation |
|---|------|------|----------|--------|-------------|
| 1 |      |      |          |        |             |

## Remediation Log
- Iteration 1: <what was fixed, re-run result>
- Iteration 2: ...

## Acceptance Decision
- Result: accepted | conditionally-accepted | rejected | blocked
- Scope coverage: <what was verified>
- Known issues: <flaky tests, out-of-scope failures>
- Follow-up items: <actions needed>
```
