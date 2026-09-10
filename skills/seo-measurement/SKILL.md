---
name: seo-measurement
description: Use when measuring SEO outcomes with explicit causal limits.
version: 1.0.0
author: Hermes Agent
license: MIT
metadata:
  hermes:
    tags: [seo, analytics, measurement, baseline, attribution]
    related_skills: [seo-geo, seo-validation]
---

# SEO Measurement

## Overview
Measure SEO work by comparing a documented baseline with observed results while keeping correlation distinct from causation.

## When to Use
- Establishing success criteria before SEO changes.
- Reporting organic search, crawl, indexation, conversion, or answer-engine observations.
- Do not use to claim that a change caused an outcome without a defensible causal design.

## Method
1. Define the decision, population, metric definitions, data sources, reporting window, and known confounders. Completion means another reviewer can reproduce the metric scope.
2. Freeze a baseline before release: capture prior-period values, seasonality context, traffic mix, annotations, and data-quality checks. Completion means baseline evidence is timestamped and retained.
3. Record the intervention precisely: pages, deployment time, intended mechanism, and concurrent changes. Completion means comparisons can be aligned to the actual exposure window.
4. Report results as observed deltas with absolute values, rates, denominators, and comparison periods. Segment material differences; completion means the result table avoids aggregate-only conclusions.
5. State causal limits. Use language such as “consistent with” unless controls, experiments, or credible counterfactuals support attribution. Completion means every causal claim names its evidence and residual uncertainty.

## Common Pitfalls
- Comparing mismatched date ranges or metric definitions.
- Treating a post-release increase as proof of causation.
- Hiding low-volume denominators, outages, migrations, or seasonality.
- Replacing the baseline after results are known.

## Verification Checklist
- [ ] Baseline predates the intervention and is reproducible.
- [ ] Results include values, periods, sources, and denominators.
- [ ] Releases and confounding events are annotated.
- [ ] Correlation and causal conclusions are explicitly separated.
- [ ] Limitations and data-quality issues are disclosed.
