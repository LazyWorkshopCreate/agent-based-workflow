# Document Maintenance Checklist

## Use For

- rename work
- move work
- archive work
- replacing superseded active documents
- cleaning up stale references after document restructuring

## Checklist

1. Confirm the target category from `docs/README.md` before moving the file.
2. Confirm which active document owns the change: design, plan, decision, status, or archive.
3. Preserve the English source of truth for active docs.
4. If archiving, move the file into `docs/archive/YYYYMM/` and prefix the filename with `YYYYMMDD_`.
5. Keep archive month folders flat.
6. Update README entries, index documents, and in-body links after every move or rename.
7. Search the repository for the old file path or name and remove stale references.
8. Absorb active conclusions into the live document set before archiving review, validation, or discovery material.
9. Record why the move or archive happened if future traceability matters.

## Naming Quick Rules

- Stable filenames: `docs/design/**`, `docs/status/**`, `docs/reference/**`
- Date-prefixed filenames: `docs/decisions/**`, `docs/plans/**`, `docs/archive/**`

## Archive Pattern

- Month folder: `docs/archive/YYYYMM/`
- Archived filename: `YYYYMMDD_original-file-name.md`

Examples:

- `docs/archive/202507/20250712_feature-analysis.md`
- `docs/archive/202507/20250719_legacy-validation-pack.md`
