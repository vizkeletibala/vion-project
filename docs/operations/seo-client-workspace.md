# SEO client workspace operating contract

## Instantiate safely

From the framework repository root, after confirming the destination does not exist:

```bash
test ! -e /opt/data/workspace/clients/<client-slug>/seo
mkdir -p /opt/data/workspace/clients/<client-slug>
cp -a templates/seo-client-workspace /opt/data/workspace/clients/<client-slug>/seo
```

Replace only generic placeholders inside the new client workspace. Do not modify the canonical template with client facts. Before work begins, set the workspace owner, approved scope, authorised sources, retention/access handling, and explicit stop conditions in `README.md` and `discovery/intake.md`.

## Record lifecycle

1. **Scope:** document consent, systems, domains, locales, exclusions, and actions requiring separate approval.
2. **Discover:** log every source inspection in `discovery/discovery-log.md`; add material claims to `discovery/evidence-register.csv`.
3. **Model:** populate business, entity, competitor, keyword/opportunity, and baseline records. Record conflicts rather than selecting the convenient version.
4. **Decide:** write an evidence-linked diagnosis and explicit choices in `strategy/`; rejected tactics and unresolved assumptions remain visible.
5. **Authorise:** create one roadmap record per bounded change. An owner approves scope before implementation.
6. **Validate:** a party independent of implementation checks the agreed live/preview target and issues a clear acceptance state.
7. **Measure:** preserve raw dated snapshots, add an interpretation record, evaluate confounders, and update experiment/results.
8. **Learn:** append to history and re-score opportunities. Never backfill certainty into old records.

## Evidence taxonomy

Every material record uses exactly one type:

| Type | Meaning | Minimum discipline |
|---|---|---|
| `FACT` | A claim supported by a direct or authoritative source. | Cite the source; state effective/observation date and limits. |
| `OBSERVATION` | What the collector directly saw or measured. | Describe the condition and method, not an inferred cause. |
| `HYPOTHESIS` | A testable explanation or expected outcome. | Define disconfirming evidence and do not silently promote it. |
| `RECOMMENDATION` | A proposed action. | Cite supporting evidence IDs, uncertainty, trade-offs, and approval state. |
| `RESULT` | Evidence captured after an intervention or elapsed period. | Record method, comparison dates, confounders, and whether the hypothesis was supported. |

Required fields for each evidence claim are:

```yaml
id: "E-YYYYMMDD-001"
type: "FACT"
statement: "<plain-language claim>"
source_url_or_artifact: "<authorised URL or workspace-relative path>"
observed_at: "YYYY-MM-DDTHH:MM:SSZ"
collector: "<profile-or-role>"
evidence_quality: "primary"
confidence: "high"
limits: "<what this evidence does not establish>"
related_entities: []
```

Allowed `evidence_quality` values: `primary`, `authoritative-third-party`, `public-observation`, `estimate`, `agent-judgment`. Allowed confidence values: `high`, `medium`, `low`. CSV evidence uses a pipe-delimited list for `related_entities` and semicolon-free plain text for single-value columns.

## Opportunity contract

An opportunity record identifies the query, page, entity issue, or market gap; cites evidence IDs; labels every assessment as measured, fact, observation, estimate, or judgment; and explains why it has its priority. Priority is one of `VERY_HIGH`, `HIGH`, `MEDIUM`, `LOW`, or `WATCH`.

A low-confidence opportunity must not outrank a high-confidence opportunity merely because an estimate looks numeric. The record must state what new evidence or threshold would change the decision.

## Implementation task gate

A task is implementation-ready only when all of these are non-empty:

- objective and evidence/reason IDs;
- affected pages/entities and bounded implementation requirements;
- non-goals and anti-spam constraints;
- observable success criteria;
- independent validation requirements and target environment;
- measurement method, baseline reference, and review date;
- rollback/reversal considerations;
- owner, approver, dependencies, and approval state.

Prohibited vague tasks include “add schema,” “write blogs,” “get backlinks,” or “make location pages” without client-specific evidence and acceptance criteria. No task is executable while `approval.status` is `DRAFT` or `REJECTED`.

## Measurement contract

- Preserve raw dated exports/captures as immutable artifacts and reference them from an interpretation record.
- Distinguish leading signals from lagging outcomes.
- Record metric definition, source, scope, timezone, collection method, comparison period, access gaps, and tracking changes.
- Evaluate seasonality, campaigns, algorithm changes, tracking changes, implementation overlap, and sample size before causal language.
- A movement is an observation. Causation requires an appropriate experiment or clearly stated limits.

## GEO sampling contract

GEO/answer-engine visibility is repeated sampling, not rank tracking. Use an approved query set derived from real customer questions and relevant entities. For every run record engine, timestamp, locale/language, context, availability, exact query ID, mention state (`yes`, `no`, or `uncertain`), approximate answer context, cited sources, competitors/entities mentioned, variance notes, and a capture artifact where permitted.

Compare samples only under materially comparable conditions. Do not evade access controls, scrape prohibited surfaces, claim unsupported engines were tested, prompt-inject third-party systems, or promise deterministic visibility.

## Independent validation and closure

Validation returns `SEO_GO` or `SEO_CHANGES_REQUESTED`, includes severity, evidence artifacts/URLs, retest scope, and accepted risks. Blockers and acceptance-blocking high findings prevent closure unless the contract explicitly permits documented risk acceptance for that class.

When closing a task:

1. link the implementation artifact and validation report;
2. append a history entry;
3. schedule the measurement review;
4. preserve unresolved risks and assumptions;
5. ensure no client data leaked into reusable framework paths or Git metadata.
