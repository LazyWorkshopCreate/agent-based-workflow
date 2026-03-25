---
name: "Maintain Docs"
description: 'Use when handling a one-shot document rename, move, archive, or cleanup request. Keywords: archive docs, move docs, rename docs.'
argument-hint: 'Action to perform, e.g.: archive obsolete analysis pack, rename backend design doc, sync template references'
agent: "agent"
---

Maintain documentation without breaking the live document set.

Requirements:

- Read [workspace instructions](../copilot-instructions.md) and [documentation management rules](../../docs/README.md).
- Read [document lifecycle workflow](../skills/document-lifecycle-workflow/SKILL.md).
- Classify the target document as `design`, `decisions`, `plans`, `status`, `reference`, or `archive` before moving it.
- Keep the invoking agent responsible for the lifecycle action itself. Delegate README, index, cross-link, and stale-reference cleanup to the `Document Ref Cleanup Executor` custom agent when that asset is available.
- Keep active documents in English.
- When archiving, move files into `docs/archive/YYYYMM/` and prefix filenames with `YYYYMMDD_`.
- Keep archive month folders flat.
- Update README entries, in-body references, and cross-links after every rename or move.
- Search the repository for the old file name or path and remove stale references.

Expected output:

- Apply the move or cleanup using the repository checklist at `docs/templates/DOC_MAINTENANCE_CHECKLIST.md`.
- Summarize which live documents and references were updated.
