---
name: "Request Code Review"
description: 'Use when a change, slice, or design update is ready for review and the next step is to prepare a concise review packet with scope, evidence, and reviewer asks. Keywords: request review, code review packet, review handoff.'
argument-hint: 'Target for review, e.g.: current branch, slice 4, design delta for gateway request flow'
agent: "agent"
---

Prepare a concise review request for the current change.

Requirements:

- Read [workspace instructions](../copilot-instructions.md).
- Read the relevant diff, changed files, governing plan or design artifact, and current verification evidence.
- Do not claim the work is complete, fixed, or passing without fresh evidence from the current run. If evidence is stale or missing, say so explicitly.
- Summarize the exact scope: what changed, what stayed out of scope, and which files or docs matter most for review.
- Include the narrowest fresh verification evidence that supports the current state.
- Call out open risks, follow-up items, or known blockers instead of burying them.
- Point reviewers to the most important design, plan, or contract references when the change depends on them.
- End with specific reviewer asks so the review focus is clear.

Expected output:

- A short review packet with summary, key files, verification evidence, open risks, and reviewer focus points.
