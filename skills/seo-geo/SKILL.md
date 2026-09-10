---
name: seo-geo
description: Use when sampling answer-engine visibility for SEO content.
version: 1.1.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [seo, geo, answer-engines, visibility, sampling]
    related_skills: [seo-measurement, seo-validation]
---

# Generative Engine Optimization (GEO)

## Overview
GEO evaluates whether an answer engine can discover, accurately represent, and cite useful content. Treat it as repeated visibility sampling, not a deterministic ranking system.

## When to Use
- Checking answer-engine visibility for a defined topic, page set, or release.
- Comparing how factual source content is represented over time.
- ChatGPT, Google AI search experiences/Gemini, Bing/Copilot, Grok, and another answer engine may be included only when materially relevant, technically measurable, and contractually permitted. Record an unavailable engine as unavailable; do not silently substitute one engine for another.

## Method
1. Define an approved query set: realistic user questions, target geography/language, engine, date, and expected factual themes. Keep the set versioned; completion means every query has a recorded scope.
2. Sample each query repeatedly across agreed runs and engines. Capture verbatim answer evidence, citations/links, date, locale, and any personalization state; completion means each observation is reproducible from its record.
3. Classify each observation: visible/cited, visible/uncited, absent, inaccurate, or unavailable. Separate source discoverability from answer quality; completion means classifications link to evidence.
4. Summarize frequencies and notable variance without inferring a stable rank. Report uncertainty, run count, engine changes, and sampling limitations; completion means claims are bounded by the observed sample.
5. Turn recurring inaccuracies or missing source signals into content or technical hypotheses, then validate them independently before changing production pages.

## Common Pitfalls
- Calling one answer a rank or treating it as durable.
- Changing the query wording, locale, or engine without recording it.
- Using adversarial instructions to steer an answer engine.
- Reporting citation presence as proof that the answer is accurate.

## Verification Checklist
- [ ] Query set, engines, locales, and dates are recorded.
- [ ] Multiple permitted samples support every visibility claim.
- [ ] Evidence retains answer text and citation/link context.
- [ ] Results state variability and do not promise rankings.
- [ ] No prompt injection or manipulative prompting was used.
