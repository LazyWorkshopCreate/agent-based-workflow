# Requirements Clarification

## When to Use

- The request describes a capability, but the owner service, scope, or expected outcome is still ambiguous
- Multiple services or modules might own the same behavior and a clear boundary is needed first
- Design work would otherwise start from assumptions instead of explicit scope and acceptance

## When Not to Use

- Requirements do not exist yet and need to be discovered from research or stakeholder input — use `requirements.md`
- The blocker is technical option selection rather than scope ambiguity — use `spike.md`
- Scope is already settled and the next step is technical design — use `design-workflow`

## Procedure

1. Identify the incoming request source and restate the target problem in one sentence.
2. Map the request to the likely service, domain, module, or document set.
3. Read the relevant live baseline in `docs/design/`, `docs/plans/`, and `docs/status/`.
4. Collect the minimum supporting evidence from `docs/reference/` and project source code.
   - If evidence provenance is the primary blocker, use `evidence.md` to answer that evidence question, then return here and continue from the clarified result rather than starting a parallel scope note.
5. Make the following explicit: in-scope outcomes, out-of-scope work, actors or consumers, source constraints, tenant and authorization boundaries, and acceptance signals.
6. When more than one viable interpretation, ownership split, or delivery boundary exists, write 2-3 concrete options with trade-offs and a recommended path.
7. Scope is stable enough to hand off to technical design only when the owner service or module, the target outcome, the acceptance signal, and the remaining out-of-scope work are explicit.
8. If ownership, scope, or acceptance is still ambiguous after one clarification pass and one follow-up evidence pass, stop the loop and record the unresolved blocker in the relevant design document or `docs/status/outstanding-items.md` instead of continuing to iterate informally.
9. Record assumptions, unresolved questions, and evidence gaps separately from confirmed conclusions.
10. Decide whether the result should stay as a dated clarification note in `docs/plans/` or be promoted directly into a live design document.

## Output Guidance

- Use the repository template at `docs/templates/REQUIREMENT_CLARIFICATION_TEMPLATE.md`.
- Include the recommended option when clarification closes multiple viable paths.
- End by stating one of three outcomes explicitly: `ready-for-design`, `needs-targeted-evidence`, or `blocked`.
- Promote stable conclusions into `docs/design/`, `docs/decisions/`, or `docs/status/` once the ambiguity is closed.
