---
name: systematic-debugging
description: 'Use when tests fail, runtime probes behave unexpectedly, or a change is blocked by an unclear root cause. Keywords: debugging, root cause, failing test, unexpected behavior, verification failure.'
argument-hint: 'Target to debug, e.g.: slice verification failure, gateway routing regression, runtime probe timeout'
user-invocable: true
---

# Systematic Debugging

## When to Use

- A test, build, probe, or runtime path fails and the root cause is not yet known
- Multiple layers might be involved: gateway, service, shared runtime, database, config, or routing
- A recent fix attempt did not hold and more guessing would widen the change set

## When Not to Use

- The main need is a standalone evidence matrix rather than issue resolution; use `trace-evidence-workflow`
- The issue is already explained and the next step is to execute an approved slice; use `implementation-execution-workflow`

## Procedure

1. State the observed failure, expected behavior, and exact failing signal.
2. Reproduce the issue with the narrowest bounded command or runtime probe.
3. Read the full error output and identify the failing layer, file, or command boundary.
4. Compare the failing path against the live design, active plan, and a nearby working example in the same codebase.
5. Trace the data or control flow across each boundary that could corrupt the result: request input, tenant context, validation, service logic, database call, serialization, and caller expectations.
6. Collect concrete evidence at the failing boundary before changing code. Prefer temporary targeted logging, narrower probes, or separate verification commands over speculative fixes.
7. Write one root-cause hypothesis and test it with the smallest possible change or probe.
8. If the hypothesis is disproved, record what was learned and form a new single hypothesis instead of stacking fixes.
9. Once the root cause is confirmed, implement the narrowest fix, rerun the original failing check first, then rerun the smallest broader regression gate that proves the path is stable.
10. If evidence is still incomplete after bounded investigation, record the blocker instead of smoothing over the gap.
    - Use the owning design document when the blocker is service-specific.
    - Use `docs/status/outstanding-items.md` when the blocker is cross-service or repository-wide.

## Output Guidance

- Report the failing signal, root cause, evidence collected, fix, and verification commands.
- Keep the debugging trail explicit when the issue crosses service or module boundaries.
- If the result is a blocker rather than a fix, say exactly which missing evidence or environment condition prevented closure.

## References

- [trace evidence workflow](../trace-evidence-workflow/SKILL.md)
- [implementation execution workflow](../implementation-execution-workflow/SKILL.md)
