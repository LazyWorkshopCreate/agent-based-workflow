# Implementation Plan

## Overview

- Domain or service: Xiaohongshu content adaptation for the agent-based workflow article
- Date: 2026-03-25
- Status: Draft

## Goal

Produce one Xiaohongshu-native carousel post based on the existing long-form WeChat article so the core message can be consumed inside Xiaohongshu without relying on a full long-form article format.

## Scope

- Reframe the existing WeChat article into a Xiaohongshu-native content position with one clear value proposition.
- Break the article into a reviewable 8-10 page carousel structure with one core message per page.
- Prepare page copy, publishing copy, and supporting publishing assets for a first Xiaohongshu release.
- Preserve the GitHub repository as the full-detail destination for readers who want the complete workflow template.

## Out Of Scope

- Direct account publishing or operational execution inside the Xiaohongshu app.
- Long-term channel operations, growth experiments, or account strategy.
- Building custom image rendering tools or an automated Xiaohongshu publishing pipeline.
- Rewriting the repository root documentation or the WeChat article source unless needed for cross-linking.

## Design And Evidence Inputs

- relevant `docs/design/` files: none
- relevant `docs/plans/` or `docs/decisions/` files: none
- relevant `docs/reference/` evidence: none
- source content: `assets/wechat/agent-based-workflow-intro.md`
- external evidence:
  - Xiaohongshu creator platform public landing page: `https://creator.xiaohongshu.com/`
  - Xiaohongshu sharing platform capability overview: `https://agora.xiaohongshu.com/doc/ability`
  - Creator workflow example for long-image slicing: `https://sspai.com/post/95712`
  - Public reporting on Xiaohongshu long-form feature rollout: `https://tech.ifeng.com/c/8ksCdosUMgc`

## Delivery Slice Table

| Slice | Goal | Prerequisites | Target files or projects | Verification | Notes |
| --- | --- | --- | --- | --- | --- |
| S1 | Define the Xiaohongshu content position and single strongest promise for the article adaptation. | Existing WeChat article is stable enough to summarize. | `assets/wechat/agent-based-workflow-intro.md`; planning notes for Xiaohongshu adaptation | Reduce the value proposition to one sentence under 25 Chinese characters or one equivalent short headline. | This slice sets the audience, hook, and main takeaway. |
| S2 | Convert the long-form article into an 8-10 page carousel information architecture. | S1 | Future Xiaohongshu draft document under `assets/xiaohongshu/`; planning notes | Check that each page has exactly one dominant message and can stand on its own. | Page count should remain within Xiaohongshu-native reading tolerance. |
| S3 | Write short-form page copy for each carousel page. | S2 | Future Xiaohongshu draft document under `assets/xiaohongshu/` | Review three random pages for 5-second readability and confirm the message is clear without extra context. | Keep each page concise and readable on mobile. |
| S4 | Define the visual and layout rules for the carousel. | S3 | Future Xiaohongshu visual brief under `assets/xiaohongshu/` | Preview cover and body page rules together and confirm they read as one visual system. | Use the repository's existing diagrams only when they remain readable on mobile. |
| S5 | Package the first-release assets: page copy, caption, hashtags, and pinned-comment guidance. | S4 | Future Xiaohongshu publishing pack under `assets/xiaohongshu/` | Validate that the package is sufficient for manual publishing without additional content writing. | The GitHub repository link should remain the full-detail destination, not the primary content container. |
| S6 | Run a lightweight release-readiness review for the first post. | S5 | Final Xiaohongshu publishing pack | Mobile preview the full carousel and confirm readability, page pacing, and final CTA clarity. | This is a readiness gate, not a live posting step. |

## Slice Commit Policy

- commit granularity: one completed delivery slice per commit
- commit gate: commit only after the slice verification passes and the slice outcome is reviewable on its own
- blocked slice handling: document blockers explicitly instead of carrying partial slice work into the next commit

## Verification Strategy

- unit or component checks: page-level readability review, one-message-per-page review, and packaging completeness review
- integration or end-to-end checks: end-to-end mobile reading pass across the full 8-10 page carousel package
- manual follow-up items:
  - confirm whether the target Xiaohongshu account has access to native long-form posting
  - compare cover options before release
  - decide whether the repository URL should appear in the main caption, final page, or pinned comment

## Risks And Closure Items

- The source article is structurally strong but too dense for direct carousel reuse; aggressive compression is required.
- Existing technical diagrams may need simplification to remain legible in a mobile carousel format.
- If the final carousel exceeds 10 pages or requires excessive caption detail, the content scope should be reduced again before release.
- The Xiaohongshu account's actual publishing capabilities may differ from public reports, so the release package should not depend on native long-form access.

## Acceptance Criteria

- The final plan supports an 8-10 page Xiaohongshu-native carousel adaptation of the current WeChat article.
- The adapted content can be understood inside Xiaohongshu without requiring the original long-form article for basic comprehension.
- The package includes page structure, page copy, publication copy, and link placement guidance for the GitHub repository.
- The release path remains valid even if native Xiaohongshu long-form posting is unavailable for the target account.