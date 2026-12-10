---
name: seo-validation
description: Use when accepting live technical SEO changes with evidence.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [seo, technical-seo, validation, acceptance, evidence]
    related_skills: [seo-measurement, seo-geo]
---

# Live Technical SEO Validation

## Overview
Accept a technical SEO change only when live, evidence-backed checks show the intended behavior and no unresolved blocking regression remains. Reviewers validate independently of the implementer.

## When to Use
- Accepting changes to crawlability, indexation directives, canonicals, redirects, sitemaps, rendering, structured data, or page metadata.
- Closing a technical SEO release or remediation.
- Do not use pre-production intent, source code, or a single tool report as sole acceptance evidence.

## Method
1. Reconcile report provenance before defining checks. Read the original report and latest correction addendum; record the exact reviewed SHA/tree and prior disposition of every finding. Query the requested remote branch and current main, safely fetch their objects, and compare ancestry and `git diff --stat <reviewed-sha> <target-sha>`. An empty tree diff makes source findings applicable to a merge commit; it does not establish deployed settings or transfer live acceptance. Inspect the actual checkout before editing or testing: a repository path may still point at an archive branch. Preserve dirty/untracked work and use an isolated pinned candidate.
2. Define acceptance criteria and affected URLs for the requested environment: expected HTTP behavior, rendered output, directives, canonical targets, internal links, and structured data as applicable. Classify each criterion as source/output, private preview or public production; completion means each maps to an appropriate check.
3. Collect live evidence from the actual authorized deployment using appropriate independent checks: request/response headers, rendered DOM, robots directives, canonical resolution, redirect chain, sitemap availability, and validator output. Record URL, timestamp, exact source/artifact identity, tool, and result. Private preview observations cannot establish public production behavior.
4. Classify findings by severity: **Blocker** prevents crawling/indexation or sends a material wrong signal on a critical URL; **High** materially affects important URL sets or structured data; **Medium** is scoped and non-blocking; **Low** is cosmetic, advisory, or documentation-only. Completion means every failed criterion has one severity and owner.
5. Require an independent reviewer—someone other than the implementer—to repeat the relevant live checks and confirm the evidence. Completion means the reviewer records an accept, reject, or conditional accept decision.
6. Accept only when all Blocker and High findings are resolved and rechecked; document any Medium/Low exceptions with owner, due date, and risk. Completion means the acceptance record is complete.

## Branch remediation and private-preview validation

- When the user requests deployment before visual validation, route the pinned build and necessary safety/privacy preflight to the lifecycle owner first. Then run full pipeline, SEO recheck and independent browser/performance lanes against that same frozen revision; gate synthesis on their actual reports. Validation alone does not authorize source fixes.
- Reuse the user's exact existing preview URL when supplied. Discover its current serving owner and retain rollback before replacement; preserve unrelated routes and services. Before cutover, inspect the effective build configuration and emitted artifact for the actual prefix, assets, both-language deep links, redirects and Back navigation—not only a root localhost server. Setting a base-path environment variable is not proof the selected build mode reads it. Do not substitute a review/standalone mode that changes locale handling, rendering or privacy sanitation for the audited static export. If the unchanged artifact cannot support the requested path, obtain a multiple-choice decision between a separate root-based private preview, an explicitly scoped descendant fix, or source-only validation; preserve the original endpoint until that decision is implemented and verified.
- Keep private previews noindex and preserve TLS/auth/access boundaries. Treat preview noindex as expected behavior, not a production-indexing defect; use labelled production-configuration fixtures only for source/output assertions. A fixture and an intended public domain do not prove actual production configuration.
- Report every original finding as newly remedied, inherited fix verified, regressed, open validation, waiting owner or not verified, with exact evidence. Distinguish new branch improvements from fixes already present in main; a full pipeline PASS does not close business-proof or performance gaps by itself. Allow an explicitly mixed disposition when an inherited mechanism carries newly changed values, or a genuine partial remedy leaves broader acceptance open. Count unique finding IDs separately from overlapping disposition labels, so the executive totals cannot imply more findings or more new fixes than the evidence supports.
- Require real browser screenshots and scoped interaction checks from the visual reviewer. For performance, record cold/warm cache, desktop/constrained-mobile conditions, browser/viewport, throttling, sample count, actual transfer encoding, critical-path/scene scheduling and applicable budget results. Inspect preview response headers before interpreting measurements: `Cache-Control: no-store` prevents representative production warm-cache testing, and an uncompressed backend cannot establish production compressed-transfer performance. Report those test-server limits rather than changing the candidate or treating them as application regressions. File sizes, unthrottled loopback timings and useful fallback rendering are not field Core Web Vitals acceptance. Mark unavailable measurements explicitly.
- Turn an owner-supplied remediation summary into specific independent checks, not an accepted verdict. For deferred scene assets, prove both absence from the opening request waterfall and a successful request at the intended interaction/scene trigger in an actually accelerated rendering session. An asset returning 200 directly, or never loading under no-WebGL fallback, proves neither lazy-loading timing nor preserved scene behavior. Recheck the affected mobile locale after longer copy. Close only the demonstrated loading/layout improvement; keep larger payload, sustained scene performance and unmeasured budgets explicitly open.
- If preview deployment is blocked, retain that gate but separate already-authorized source-only validation through supported dependency changes; do not label unavailable live checks passed or keep all useful audit work stalled without a reason.

## Pipeline and final-review reconciliation

1. **Separate test startup from executed failures.** Read stage records and the exact failure logs before summarizing a red pipeline. A launcher failure that ran zero tests is not the same result as a recovered suite that executed and failed. Preserve both records and distinguish static-export checks from standalone/review-server checks. If branch attribution matters, compare the pinned branch and pinned main in the same toolchain, build mode, prefix and browser harness; without that control, call failures unresolved rather than declaring them all new regressions or all stale tests. Report test executions and unique failing titles separately when projects repeat cases.
2. **Bind each result to the artifact actually exercised.** Record source SHA/tree, build configuration, output manifest and served-file digests independently. Builds from the same commit can differ in generated build IDs. Report raw byte equality separately from equality after an explicitly documented normalization; never transfer a normalized comparison into a claim that independently rebuilt and deployed artifacts are byte-identical.
3. **Score against the real contract and observed environment.** Inspect repository performance/scene contracts, not only package scripts, before saying no budget exists. Record the browser's actual adapter and figure/scene readiness. Missing GPU devices in a container prove that the reviewer lacked acceleration, not that the physical host lacks a GPU. An asset absent from a fallback waterfall can still exist in the artifact and be referenced by the accelerated path; inspect the manifest and client references before declaring it absent or inapplicable. Do not equate on-disk bytes with compressed-transfer budget results.
4. **Reconcile claims against retained measurements before acceptance.** Match every consequential timing or visual claim to its labelled run, browser flags, rendering state, measurement file and screenshot. If a claimed delay has no supporting retained sample or conflicts with another run, retain it as an unverified conditional risk and require a deterministic reproduction; do not promote it to a confirmed defect. Compare base and candidate source to distinguish inherited state-specific defects from branch changes, while keeping causal limits explicit.
5. **Deliver the audit without inventing repair authority.** A complete validation can conclude CHANGES_REQUIRED. Preserve independent report bytes and record substantive corrections in the final synthesis. Recompute the digests printed in report tables before packaging; distinguish a transcription error from artifact drift and attach an explicit erratum if originals are preserved. Deliver a small verified bundle of the final verdict and safe supporting reports, excluding raw private logs, source archives and error-context dumps. State what was remedied, what was inherited, what remains unproven and the smallest next check; do not launch fixes, rewrite tests or merge merely because the audit is complete.

## Common Pitfalls
- Accepting staging evidence as proof of production behavior.
- Testing only a happy-path URL when templates or redirects affect a set.
- Downgrading material crawl, canonical, or noindex faults without evidence.
- Letting the implementer self-approve the release.

## Verification Checklist
- [ ] Reviewed and tested source identities are reconciled; newly remedied findings are distinguished from inherited fixes.
- [ ] Actual authorized URLs and timestamps are captured, with source/output, private-preview and public-production acceptance scopes separated.
- [ ] Evidence covers applicable technical signals, not only one crawler report.
- [ ] Findings have severity, owner, and resolution evidence.
- [ ] An independent reviewer repeated relevant checks and recorded a decision.
- [ ] No unresolved Blocker or High finding remains at acceptance.
