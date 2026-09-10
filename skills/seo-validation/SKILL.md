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
1. Define acceptance criteria and affected URLs before validation: expected HTTP behavior, rendered output, directives, canonical targets, internal links, and structured data as applicable. Completion means each criterion maps to a live check.
2. Collect live evidence from the deployed public experience using appropriate independent checks: request/response headers, rendered DOM, robots directives, canonical resolution, redirect chain, sitemap availability, and validator output. Record URL, timestamp, tool, and result; completion means evidence is traceable.
3. Classify findings by severity: **Blocker** prevents crawling/indexation or sends a material wrong signal on a critical URL; **High** materially affects important URL sets or structured data; **Medium** is scoped and non-blocking; **Low** is cosmetic, advisory, or documentation-only. Completion means every failed criterion has one severity and owner.
4. Require an independent reviewer—someone other than the implementer—to repeat the relevant live checks and confirm the evidence. Completion means the reviewer records an accept, reject, or conditional accept decision.
5. Accept only when all Blocker and High findings are resolved and rechecked; document any Medium/Low exceptions with owner, due date, and risk. Completion means the acceptance record is complete.

## Common Pitfalls
- Accepting staging evidence as proof of production behavior.
- Testing only a happy-path URL when templates or redirects affect a set.
- Downgrading material crawl, canonical, or noindex faults without evidence.
- Letting the implementer self-approve the release.

## Verification Checklist
- [ ] Live public URLs and timestamps are captured for every criterion.
- [ ] Evidence covers applicable technical signals, not only one crawler report.
- [ ] Findings have severity, owner, and resolution evidence.
- [ ] An independent reviewer repeated relevant checks and recorded a decision.
- [ ] No unresolved Blocker or High finding remains at acceptance.
