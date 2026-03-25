# Systematic Debugging

## When to Use

- A test, build, probe, or runtime path fails and the root cause is not yet known
- Multiple layers might be involved: gateway, service, shared runtime, database, config, or routing
- A recent fix attempt did not hold and more guessing would widen the change set

## When Not to Use

- The main need is a standalone evidence matrix rather than issue resolution; use `discovery-workflow` (`evidence.md`)
- The issue is already explained and the next step is to execute an approved slice; use `implementation.md`

## Procedure

1. State the observed failure, expected behavior, and exact failing signal.
2. Reproduce the issue with the narrowest bounded command or runtime probe.
3. Read the full error output and identify the failing layer, file, or command boundary.
4. Compare the failing path against the live design, active plan, and a nearby working example in the same codebase.
5. Trace the data or control flow across each boundary that could corrupt the result: request input, tenant context, validation, service logic, database call, serialization, and caller expectations.
6. Collect concrete evidence at the failing boundary before changing code. Prefer temporary targeted logging, narrower probes, or separate verification commands over speculative fixes.
7. Write one root-cause hypothesis and test it with the smallest possible change or probe.
8. If the hypothesis is disproved, record what was learned and form a new single hypothesis instead of stacking fixes.

## Output Guidance

- Report the observed failure, confirmed root cause, the fix applied, and fresh verification evidence.
- When the root cause cannot be confirmed, report what was eliminated and the next hypothesis to test.
