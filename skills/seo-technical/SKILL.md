---
name: seo-technical
description: Use when auditing or improving technical SEO. Produce evidence-backed, prioritized fixes.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [seo, technical-seo, crawlability, indexing, performance]
    related_skills: [seo-content, seo-local]
---

# Technical SEO

## Overview
Use this workflow to identify and prioritize technical conditions that affect crawling, indexing, rendering, performance, and search-result eligibility. Report observed evidence, not assumptions or rank guarantees.

## When to Use
- Auditing a site before or after a release, migration, redesign, or CMS change.
- Investigating crawl, indexation, structured-data, canonical, or performance issues.
- Do not use this alone to create content strategy or local-business pages.

## Method
1. **Define scope.** Record audited hostnames, representative URL sets, environment, date/time, tools, and access limits. Completion: scope distinguishes production from staging and identifies excluded areas.
2. **Establish crawl and index controls.** Inspect status codes and redirect chains; `robots.txt`; meta/X-Robots-Tag directives; XML sitemaps; canonicals; pagination or faceting rules; and internal-link reachability. Completion: every material finding cites affected URLs and the observed directive or response.
3. **Check renderability and page quality signals.** Verify that primary content, titles, meta descriptions, headings, language, mobile viewport, images, and internal links are available to users and render without material client-side failures. Completion: record test URLs and the observed HTML/rendered result.
4. **Assess performance and resilience.** Measure a representative template sample with documented tooling; inspect blocking resources, image delivery, caching, JavaScript errors, and server failures. Completion: preserve metric values, test conditions, and template/URL samples; do not infer sitewide results from one page.
5. **Validate structured data and duplicate signals.** Check schema syntax and visible-content alignment, canonical consistency, duplicate or near-duplicate URL variants, hreflang when applicable, and broken links. Completion: each issue identifies its evidence and whether it is sitewide, template-specific, or URL-specific.
6. **Prioritize remediation.** Rank work by severity, affected scope, confidence, effort, and dependencies. Completion: each recommendation has an owner-ready action, acceptance test, and rollback consideration where changes are risky.
7. **Verify after change.** Re-test the affected URLs and controls after deployment, compare to baseline, and note what remains unverified. Completion: close an item only with post-change evidence.

## Evidence Output
Deliver an auditable table containing:

| Finding | Severity | Scope/sample | Evidence | Recommended action | Acceptance test | Status |
|---|---|---|---|---|---|---|

Also include:
- Scope, timestamp, tools, access constraints, and URLs sampled.
- Raw observations or reproducible commands/exports where permitted.
- A distinction between observed defects, hypotheses, and items requiring search-engine data.
- No promise of rankings, traffic, crawling, or indexing outcomes.

## Common Pitfalls
1. Treating a valid HTTP response as proof that a page is indexable; inspect directives, canonicalization, and content too.
2. Declaring performance results sitewide from a single URL; sample relevant templates and conditions.
3. Changing robots, canonicals, redirects, or sitemaps without a rollback and post-deploy check.
4. Reporting tool warnings as defects without confirming the underlying page behavior.

## Verification Checklist
- [ ] Frontmatter and scope are complete.
- [ ] Every material finding has URL-level or template-level evidence.
- [ ] Recommendations include an acceptance test and priority rationale.
- [ ] Post-change verification is recorded or explicitly pending.
- [ ] Claims are limited to observed conditions and supported inferences.
