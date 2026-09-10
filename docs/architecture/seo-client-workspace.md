# SEO client workspace architecture

## Purpose

This contract separates reusable SEO method from client operational data. The framework repository contains only generic templates and operating rules. Each instantiated workspace contains the facts, evidence, decisions, work records, and results for one authorised engagement.

## Source and data boundary

| Material | Canonical location | Repository policy |
|---|---|---|
| Reusable method and blank records | `vion-project/templates/seo-client-workspace/` and framework documentation | May be version controlled after client-data review. |
| Client operational state | `/opt/data/workspace/clients/<client-slug>/seo/` | Outside this repository by default; apply the engagement's access, retention, and backup policy. |
| Credentials, tokens, private exports, personal data | Approved secret store or access-controlled source system | Never place in the template, roadmap prose, history, or framework Git repository. |

A client workspace may link to an authorised artifact but should not duplicate sensitive source data unnecessarily. Store only data required for the engagement. Record access limits rather than bypassing them. Do not put client names, domains, queries, competitors, metrics, screenshots, or findings into reusable templates, shared skills, profile configuration, commit messages, or shared task descriptions.

## Workspace topology

```text
clients/<client-slug>/seo/
├── README.md
├── business-profile.yaml
├── discovery/
│   ├── intake.md
│   ├── discovery-log.md
│   └── evidence-register.csv
├── competitors/
│   ├── README.md
│   └── competitor-record.yaml
├── keyword-map/
│   ├── README.md
│   └── opportunity-record.yaml
├── entity-map/
│   ├── README.md
│   └── entity-record.yaml
├── baseline/
│   ├── README.md
│   ├── baseline-record.yaml
│   └── geo-query-set.yaml
├── strategy/
│   ├── strategy.md
│   └── assumptions-and-decisions.md
├── roadmap/
│   ├── README.md
│   └── implementation-task.md
├── measurements/
│   ├── README.md
│   ├── measurement-record.yaml
│   └── geo-sampling-record.yaml
├── experiments/
│   ├── README.md
│   └── experiment-record.yaml
├── history/
│   ├── README.md
│   └── history-log.csv
└── validation/
    ├── README.md
    └── validation-report.md
```

Folders contain repeatable record templates. Copy and rename a record for each real item; do not overwrite the blank contract file. Dated raw exports or captures may be added beneath the relevant folder when permitted.

## Information flow and ownership

```text
Authorised sources → evidence register → profile/entity/competitor records
                   → baseline → opportunities → strategy → approved roadmap
                   → independent validation → measurement/result → re-prioritisation
```

- The strategy owner maintains discovery, evidence, opportunities, strategy, and interpretation.
- Implementers act only on approved implementation-task records and do not invent strategy.
- An independent validator inspects the agreed live or preview surface and records acceptance; the implementer cannot approve its own work.
- Measurement preserves raw snapshots separately from interpretations and does not silently rewrite history.

## Invariants

1. Every material claim uses the evidence taxonomy and includes source, observation time, collector, confidence, and limits.
2. Recommendations and tasks cite evidence IDs; hypotheses remain hypotheses until a result supports or rejects them.
3. Qualitative bands are preferred when values are estimated. Numerical-looking precision is not evidence.
4. Raw measurements and history are append-only. Corrections add a superseding entry rather than erasing the prior record.
5. Every unavailable, skipped, or inapplicable discovery area records a reason.
6. No crawl, login, contact, publication, listing edit, deployment, paid purchase, or collection of unnecessary personal data occurs outside explicit scope.
7. GEO records are samples under stated conditions, not deterministic rankings or guarantees.
