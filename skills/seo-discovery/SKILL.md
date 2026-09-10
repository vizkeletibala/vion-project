---
name: seo-discovery
description: Use when discovering SEO opportunities before drafting recommendations.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [seo, discovery, audit, intent]
    related_skills: [seo-core, seo-search-research]
---

# SEO Discovery

## Overview
Use a bounded discovery process to understand a site, audience needs, search intent, content gaps, and technical constraints before proposing SEO work. Discovery produces hypotheses and an evidence trail, not client facts or promised outcomes.

## When to Use
- Starting an SEO audit, opportunity map, content inventory, or prioritised backlog.
- Comparing approved pages, search results, or performance exports.
- Do not use as authority to crawl beyond scope, access private systems, publish, or change external properties.

## Method
1. **Confirm boundaries.** Capture approved domains, locales, devices, date range, data access, crawl limits, and who may approve recommendations. Exclude anything not explicitly in scope.
2. **Inventory the available evidence.** List source, retrieval date, coverage, and limitation for pages, analytics exports, search-console data, structured data, and search-result observations.
3. **Map intent, not just terms.** Group observed queries or page themes by the task a searcher is trying to complete: learn, compare, navigate, evaluate, or act. Mark mixed or unclear intent as uncertain.
4. **Assess page utility.** For each candidate page, note audience, intent fit, originality, clarity, accessibility, internal-link context, indexability signals, and evident duplication or cannibalisation. Do not diagnose invisible causes as facts.
5. **Create opportunity hypotheses.** Use the form: evidence → possible issue/opportunity → recommended validation → expected user benefit → risk/dependency. Rank by impact confidence, effort, and approval dependency.
6. **Preserve uncertainty.** Label findings as `verified`, `corroborated`, `indicative`, `assumption`, or `unknown`. Search-result snapshots and tool scores are time-bound indicative evidence, not stable truth.
7. **Hand off safely.** Deliver recommendations only; require approval before implementation, publication, outreach, tracking changes, indexing requests, or third-party updates.

## Non-Negotiables
- Do not invent client facts or fill content gaps with unverified claims.
- Do not keyword-stuff, use manipulative pages or hidden text, copy content, fabricate links, or promise rankings.
- Do not create, solicit, edit, or present fake reviews.
- Do not make unauthorised external changes or access systems outside the approved scope.

## Common Pitfalls
1. **Confusing absence of evidence with evidence of absence.** Record `unknown` and specify the validation needed.
2. **Making a crawl score the diagnosis.** Tie every recommendation to observed page/user evidence and constraints.
3. **Prioritising volume alone.** Balance intent fit, usefulness, feasibility, and evidence confidence.

## Verification Checklist
- [ ] Scope, access limits, and sources are documented.
- [ ] Every finding states evidence, date, limitation, and confidence class.
- [ ] Opportunities are hypotheses with a validation step, not asserted diagnoses.
- [ ] Proposed work improves user utility rather than keyword repetition.
- [ ] No client facts, false claims, copied content, fake reviews, or unauthorised changes appear.
