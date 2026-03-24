---
name: test-driven-development
description: 'Use when a feature or bugfix changes code behavior and a practical automated harness or failing-first verification asset can be used. Keywords: TDD, test first, failing test, bugfix, regression proof.'
argument-hint: 'Target for test-first, e.g.: routing fix, validation helper change, query regression'
user-invocable: true
---

# Test-Driven Development

## When to Use

- A feature or bugfix changes code behavior and a practical automated harness already exists or can be added cheaply
- The task needs a regression proof that should fail before the fix and pass after it
- The change is code-focused rather than primarily documentation, evidence, or planning work

## When Not to Use

- The task is documentation-only, evidence-only, or design-only
- No practical automated harness or failing-first verification asset can be created within the slice boundary; make the fallback verification path explicit instead of pretending TDD happened

## Procedure

1. Define the smallest behavior change that needs proof.
2. Write the narrowest failing test or failing-first verification asset before changing production code.
3. Run that check and confirm it fails for the expected reason.
4. Implement the smallest code change that should satisfy the failing check.
5. Rerun the narrow failing check first, then run the smallest broader regression gate that proves the surrounding path still holds.
6. Refactor only after the behavior is green and keep the verification path intact.
7. If the test cannot be made to fail for the right reason, stop and fix the test design before continuing.

## Output Guidance

- Report the failing-first asset, the failing signal, the minimal code change, and the final passing evidence.
- When TDD is not practical, say why and make the fallback verification path explicit.

## References

- [breakdown test](../breakdown-test/SKILL.md)
- [implementation execution workflow](../implementation-execution-workflow/SKILL.md)
