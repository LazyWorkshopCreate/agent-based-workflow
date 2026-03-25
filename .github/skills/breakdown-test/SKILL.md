---
name: breakdown-test
description: 'Use when strengthening test and acceptance coverage. Keywords: test breakdown, acceptance, integration test, verification planning.'
argument-hint: 'Target to break down tests for, e.g.: user queries, inventory write workflows, gateway enforcement'
user-invocable: true
---

# Breakdown Test

## When to Use

- A delivery slice needs explicit layered verification and acceptance coverage
- The repository needs a concrete test view rather than a vague statement that something should be tested
- Authorization, validation, error behavior, or cross-service flow risks must be decomposed into checks

## Procedure

1. Define the scope under test: one service, one endpoint family, one delivery tranche, or one runtime path.
2. Read the relevant live design, plan, and status documents first.
3. Identify the high-risk axes: authorization, validation, error behavior, transaction boundaries, and data projection correctness.
4. Use the same standalone-verification decision rule as `breakdown-feature-implementation`: create a standalone test breakdown only when isolation risk is high, cross-service or gateway verification is required, or the scope needs more than about 10 distinct verification scenarios.
5. If an implementation breakdown already exists and the rule above does not justify a standalone test artifact, update that existing breakdown instead of creating a second planning document.
6. Break coverage into layers: unit or component checks, integration checks, end-to-end or gateway checks, and manual acceptance items.
7. For each layer, specify the target behavior, setup needs, and passing signal.
8. Separate automatable checks from manual follow-up and from design gaps that must be pushed back into live docs.

## Output Guidance

- Use `docs/templates/TEST_BREAKDOWN_TEMPLATE.md` for standalone test and acceptance planning when the decision rule above says the test plan should stand alone.
- If verification was first captured inside an implementation breakdown and later outgrows that document, create the standalone test breakdown as a follow-up rather than keeping two partially authoritative plans.
- When possible, update the existing implementation breakdown instead of creating a disconnected parallel test document.
