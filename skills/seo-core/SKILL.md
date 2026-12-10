---
name: seo-core
description: Use when planning or reviewing ethical, evidence-led SEO work.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [seo, strategy, evidence, governance]
    related_skills: [seo-discovery, seo-search-research]
---

# SEO Core

## Overview
Use this skill to keep SEO work useful, truthful, measurable, and within the authorised scope. Treat search visibility as an outcome of serving an audience well, not as a reason to manipulate search engines or users.

## When to Use
- Building an SEO brief, content recommendation, on-page review, or measurement plan.
- Evaluating a proposed SEO tactic for quality, evidence, and risk.
- Do not use to invent client details, publish changes, or promise rankings.

## Method
1. **Set scope.** Record the approved site, market, audience, page type, owner, and permitted actions. If an item is unknown, label it `unknown`; do not infer it.
2. **Define the user task.** State the query intent and the page's practical job in one sentence. Prefer a specific, helpful answer over a keyword target.
3. **Build an evidence ledger.** Classify every material statement:

   | Class | Meaning | Handling |
   |---|---|---|
   | Verified | Directly supported by an approved first-party source or measurement | Cite source and date. |
   | Corroborated | Supported by two credible independent sources | Cite both and note limits. |
   | Indicative | A trend, estimate, or third-party observation | Qualify; validate before relying on it. |
   | Assumption | Needed for planning but not evidenced | Mark explicitly and seek confirmation. |
   | Unknown | No reliable evidence | Do not convert into a claim. |

4. **Recommend the smallest useful change.** Focus on accuracy, clear information architecture, accessible headings, descriptive links, original helpful content, and technically sound indexing where authorised.
5. **Measure without overclaiming.** Use a baseline, date range, segment, and metric definition. Report correlation as correlation; rankings, traffic, and conversions are uncertain and may have multiple causes.
6. **Obtain approval before action.** Recommendations are not permission to edit, publish, change tracking, request indexing, contact third parties, or alter external listings.

## Owner decisions and executable handoffs

1. Before drafting a remediation brief, read both the original findings and any correction addendum. Use the addendum for its exact candidate's disposition; do not present already-closed baseline defects as new implementation work.
2. Ask material business questions together using the multiple-choice clarification tool before authorizing substantive copy. Cover only unresolved choices such as identity, positioning, supported services, geography and pricing. Record the answers in the brief, retain them across handoffs, and ask again only for a genuine conflict or new decision. Before forwarding a reviewer's `WAITING_OWNER` item, reconcile it against that decision register: an optional alternative name or legal-name display does not reopen an already approved public identity. Preserve the independent report and record the reconciliation externally rather than rewriting its historical verdict.
3. Keep conditional decisions conditional. Approval to publish starting prices after amounts, inclusions and tax wording are supplied is not approval to invent those inputs. Likewise, targeting a city does not establish an office, local-business eligibility or verified location claim; commercial language priority does not authorize changing route architecture.
4. Provide a copy-paste brief with explicit source/report paths, intended branch, historical reviewed commit, current-source verification, allowed changes, forbidden external actions, validation commands to discover, and finding-by-finding deliverables. For the user's host-side Codex session, follow the `codex` skill's Compose-derived host-path workflow throughout the brief and prompt; shared mounted reports do not require extraction. Offer a small verified bundle only as optional convenience or when the receiving environment truly lacks shared access, then provide receiver-local paths.
5. Separate local implementation authority from push, PR, merge, deployment, tracking and indexing authority. Preserve the user's publication ownership and ask about additional business decisions before changing the affected content; continue independent mechanical work.
6. Translate owner answers into explicit implementation boundaries, not only business prose: a qualified-enquiry definition does not authorize analytics/form/CRM changes, and tests/layout-only approval does not authorize changing fallback, navigation or scene behavior. Carry excluded behavior changes into the remaining-findings section rather than telling Codex to fix every failed test at any cost.

## Non-Negotiables
- Never include client facts, testimonials, credentials, prices, availability, locations, or results unless supplied and verified for the approved work.
- Never keyword-stuff, cloak, use doorway pages, hide text, fabricate links, copy or closely paraphrase protected content, or make false/absolute claims.
- Never create, solicit, edit, or present fake reviews.
- Never make unauthorised external changes, including publishing, CMS edits, analytics changes, link outreach, directory/profile updates, or search-engine submissions.

## Common Pitfalls
1. **Treating a tool estimate as fact.** Keep it `indicative` and state its source and date.
2. **Optimising wording instead of usefulness.** Re-check whether the page answers the user's task clearly.
3. **Calling a forecast a result.** Separate baseline, hypothesis, and observed outcome.

## Verification Checklist
- [ ] Scope, owner, and allowed actions are recorded.
- [ ] Every material statement has an evidence class or is removed.
- [ ] Unknowns and assumptions are visible.
- [ ] Recommendations contain no unsupported client facts or ranking guarantees.
- [ ] No prohibited manipulation, copied content, fake reviews, or external changes are included.
