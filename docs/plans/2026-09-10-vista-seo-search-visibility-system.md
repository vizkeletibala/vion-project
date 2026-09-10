# Vista SEO & Search Visibility System — Implementation Plan

> **For Hermes:** Execute only after explicit Vion approval. Use the existing profile/delegation/Kanban model; do not add a Hermes core tool or a permanent client-specific agent.

**Goal:** Create a reusable, evidence-led SEO operating system that supports bespoke, measurable client strategy while separating reusable methodology, client facts, implementation, independent QA, and iteration.

**Architecture:** Keep the framework versioned in `vion-project`; expose its generic skills to profiles from one external skill directory rather than copying divergent versions. Create **Vista** as the SEO strategy/orchestration profile on `openai-codex/gpt-5.6-terra`. Vista delegates bounded specialist analyses and never self-validates implemented work. **Vantage** becomes the independent live-site SEO acceptance gate; **Veto** audits evidence provenance and strategy/claim discipline when the engagement warrants a second gate.

**Tech stack:** Hermes profiles, `skills.external_dirs`, existing delegation and Kanban, Markdown/YAML/CSV workspace artifacts, browser/HTTP inspection, optional source-controlled templates.

---

## 1. Grounded current architecture

| Concern | Current evidence | Consequence |
|---|---|---|
| Vion framework repository | `vion-project` is clean and intentionally a seed repository with reusable-template/documentation intent: `ONBOARDING.md:120-175`. | Make it the source-controlled home for the SEO framework and workspace template. |
| Hermes core | `vion-hermes-agent/AGENTS.md:13-27,71-74` requires capabilities to live at the edges where possible. | Do **not** modify Hermes core or create a permanent SEO model tool. |
| Existing orchestrator | `profiles/vaizen/SOUL.md:89-142` assigns Vaizen decomposition, role routing, Kanban, acceptance criteria, and verification. | Vaizen owns framework rollout/portfolio coordination; Vista owns client-level SEO strategy. |
| Existing QA | `profiles/vantage/SOUL.md:22-41` already requires live navigation, screenshots, accessibility/console inspection, defects, retest, and go/no-go. | Extend Vantage with SEO validation; do not turn it into the strategist. |
| Profile isolation | Hermes profiles have isolated homes/config/skills; the framework supports `skills.external_dirs` (`agent/skill_utils.py:421-582`). | Use one canonical external skill directory; profiles reference it rather than receiving client-specific copies. |
| Existing profiles | Vaizen, Vanguard, Vantage, Vector, Vesper, Veto, Vulcan are installed; profile listing confirms no Vista profile. | Create Vista only after approval. Use ephemeral delegated roles for SEO specialties. |
| Törökméz | Existing material is an unofficial private concept under `workspace/experiments/`; it is not a validated business SEO record. | Treat Törökméz as a fresh client onboarding; do not inherit unverified facts from concept work. |

### Decision

- **Framework source of truth:** `/opt/data/workspace/repos/vion-project/`
- **Canonical reusable skills:** `/opt/data/workspace/repos/vion-project/skills/`
- **Client operational state:** `/opt/data/workspace/clients/<client-slug>/seo/` (excluded from the framework repo by default; client data/evidence may be sensitive or contractual).
- **No duplicate client skills, no per-client agents, no Hermes-core changes.**

## 2. Target operating model

```text
Reusable skills (method) ───────────────┐
                                         ▼
Vaizen (portfolio/framework) → Vista (client SEO strategy)
                                         │
          ┌──────────────────────────────┼──────────────────────────────┐
          ▼                              ▼                              ▼
 Search research                    Technical SEO                  Local / GEO / content
 (bounded subagent roles)           (bounded subagent roles)       (activate only when relevant)
          └──────────────────────────────┴──────────────────────────────┘
                                         ▼
                         client workspace: evidence → opportunity model → strategy → roadmap
                                         ▼
                           Vulcan/Vesper/Vanguard implement approved work
                                         ▼
                            Vantage independently validates live implementation
                                         ▼
                       measurement history → Vista analysis → revised roadmap

                           Veto (optional independent evidence/claim quality gate)
```

### Ownership and boundaries

| Actor | Owns | Must not own |
|---|---|---|
| Vaizen | framework evolution, cross-client prioritisation, phase gates | client-specific strategy execution details |
| Vista | discovery orchestration, diagnosis, opportunities, strategy, prioritisation, measurement interpretation | approving its own implementation or inventing evidence |
| Search research role | queries, intent, SERP/competitor evidence, multilingual variants | site changes or recommendation approval |
| Technical SEO role | crawl/index/render/URLs/metadata/schema/performance diagnosis | marketing strategy unsupported by audit evidence |
| Local SEO role | listings, NAP, geography, reviews/reputation signals, Local Pack | activation for non-local businesses |
| GEO role | answer-engine visibility sampling, entity clarity, citation-worthiness | deterministic “AI ranking” claims or prompt stuffing |
| Content strategy role | information architecture, content gaps/briefs/internal linking | filler, doorway pages, copied content |
| Measurement role | baselines, data freshness, movements, experiment/result analysis | causal claims without enough evidence |
| Implementers | approved, implementation-ready tasks | inventing SEO strategy |
| Vantage | independent live SEO/QA acceptance and regression detection | strategy ownership or approving its own implementation |
| Veto | evidence provenance, claim/guardrail quality, optional second gate | duplicating Vantage browser QA |

## 3. Reusable skill structure

Create a deliberately small, canonical family under `vion-project/skills/`. Each skill contains **how to work**, templates, quality thresholds, and guardrails—never a client name, address, competitor, keyword, performance result, credential, or vendor account fact.

```text
skills/
  seo-core/                 # evidence taxonomy, guardrails, task contract, source/freshness rules
  seo-discovery/            # ordered onboarding workflow and handoff formats
  seo-search-research/      # demand, intent, SERP, competitor and language-variant methodology
  seo-technical/            # crawl/index/render/canonical/schema/link/performance audit methodology
  seo-local/                # conditional local listings/NAP/citation/reputation methodology
  seo-content/              # IA, page/content-gap/brief/consolidation methodology
  seo-geo/                  # answer-engine sampling, entity/fact/citation methodology
  seo-measurement/          # baseline, time series, attribution cautions, experiments, re-scoring
  seo-validation/           # Vantage acceptance checklist, severity and retest format
```

**Avoid fragmentation:** `seo-core`, `seo-discovery`, and `seo-validation` are shared contracts; the six domain skills are loaded only for their assigned analysis. No `seo-torokmez`, `restaurant-seo`, or “SEO agent” skill is permitted.

**Distribution:** add the canonical `vion-project/skills` path to `skills.external_dirs` of Vista, Vantage, and Vaizen after file validation. Load only the minimum skill set for each task. A profile-local override requires an explicit documented reason and Veto review.

## 4. Client SEO workspace contract

Create a template at `templates/seo-client-workspace/`; instantiate it as an operational workspace outside the framework repository.

```text
clients/<client-slug>/seo/
  README.md                         # scope, owners, consent/access boundary, workspace index
  business-profile.yaml             # business facts and source/confidence, conversions, markets
  discovery/
    intake.md
    discovery-log.md
    evidence-register.csv
  competitors/                      # candidate list, evidence, comparison snapshots
  keyword-map/                      # intent clusters and opportunity records
  entity-map/                       # business/service/location/brand relationships and conflicts
  baseline/                         # dated technical/search/local/GEO baselines
  strategy/
    strategy.md
    assumptions-and-decisions.md
  roadmap/                          # implementation-ready tickets, priority, dependency, status
  measurements/                     # append-only dated exports/snapshots and interpretation
  experiments/                      # hypothesis, intervention, expected signal, result
  history/                          # immutable dated decision/action/validation log
  validation/                       # Vantage reports and acceptance status
```

### Evidence record schema

Every finding, decision, or result has:

```yaml
id: E-YYYYMMDD-###
type: FACT | OBSERVATION | HYPOTHESIS | RECOMMENDATION | RESULT
statement: "Plain-language claim"
source_url_or_artifact: "URL or workspace-relative path"
observed_at: "ISO-8601 timestamp"
collector: "profile/role"
evidence_quality: primary | authoritative-third-party | public-observation | estimate | agent-judgment
confidence: high | medium | low
limits: "What this does not establish"
related_entities: []
```

- **FACT** must cite a direct/authoritative source.
- **OBSERVATION** says what was observed, not why.
- **HYPOTHESIS** is testable and never silently promoted.
- **RECOMMENDATION** links to the evidence IDs it relies on.
- **RESULT** records post-change evidence, method, dates, and confounders.

## 5. Standard discovery workflow

Vista runs this sequence, skipping only steps explicitly marked “not applicable” with a reason:

1. Business and conversion discovery.
2. Entity discovery and conflicting-fact check.
3. Website technical audit.
4. Existing search footprint analysis.
5. Competitor discovery.
6. Keyword/search-intent and Hungarian/international variant research where relevant.
7. SERP analysis.
8. Local SEO analysis **only if** customers seek a place/service geographically.
9. GEO/AI visibility baseline **only for material answer-engine queries**.
10. Citation/backlink analysis proportional to the business and available evidence.
11. Content and information-architecture gap analysis.
12. Opportunity scoring with evidence labels.
13. Bespoke strategy and prioritised roadmap.

**Stop conditions:** no crawling beyond agreed scope; no login, contact, review solicitation, listing edit, publication, deployment, or paid-tool purchase without client/user approval. Do not collect unnecessary personal data.

## 6. Opportunity model

Use qualitative bands unless a metric is genuinely measured. Do not manufacture precision.

| Dimension | Typical inputs | Evidence label |
|---|---|---|
| Demand / intent fit | query volume where licensed, SERP composition, recurring query patterns | measured or estimate |
| Current visibility | Search Console, rank sample, indexed pages, mention sampling | measured/observation |
| Competition / difficulty | SERP authority/features, local pack density, content quality | estimate + agent judgment |
| Business / conversion value | conversion path, margin, qualified lead relevance | fact + agent judgment |
| Geographic / entity relevance | service area, proximity, location relationship | fact/observation |
| Existing authority | citations, links, brand/entity signals | measured/observation |
| Implementation cost / time-to-impact | implementation scope/dependency | estimate |
| GEO relevance | answer-engine query relevance/entity citation opportunity | observation/judgment |

### Priority rule

Vista assigns **Very High / High / Medium / Low / Watch** using an explainable narrative:

```markdown
Opportunity: <query, page, entity issue, or market gap>
Evidence: <evidence IDs>
Demand/intent: HIGH (estimate)
Business value: HIGH (fact + judgment)
Current visibility: LOW (measured)
Competition: MEDIUM (estimate)
Effort: LOW/MEDIUM (estimate)
Priority: VERY HIGH
Why now: <specific business fit, achievable route, dependencies, uncertainty>
What would change the decision: <missing evidence or result threshold>
```

A low-confidence opportunity cannot outrank a high-confidence one merely because its numerical-looking score is attractive. Numbers are servants, not witnesses.

## 7. Strategy and implementation interface

### Strategy output

`strategy/strategy.md` must include:

1. Business objective and primary conversions.
2. Baseline and material constraints.
3. Evidence-linked diagnosis.
4. Where the client can realistically win—and where it should not compete.
5. Chosen strategic bets, explicitly rejecting unsupported default tactics.
6. Opportunity table and priority rationale.
7. Measurement plan, dates, and leading/lagging indicators.
8. Risks, assumptions, approval decisions, and next review date.

### Implementation-ready roadmap record

Every implementation task must contain:

```markdown
Objective:
Evidence/reason: <E-ids>
Affected pages/entities:
Implementation requirements:
Non-goals / anti-spam constraints:
Success criteria:
Vantage validation requirements:
Measurement method, baseline, and review date:
Rollback / reversal considerations:
Owner and dependency:
```

No task may say “add Schema,” “write blogs,” “get backlinks,” or “make location pages” without business-specific evidence and explicit success/validation criteria.

## 8. Vantage SEO acceptance contract

Extend Vantage’s existing live browser QA contract through `seo-validation` and a short SOUL addendum. It must inspect the production or agreed preview domain, not merely source code.

### Severity

- **BLOCKER:** production domain accidentally blocked/noindex when it should be indexable; wrong canonical cross-domain; robots disallows intended primary content; fatal render/HTTP/redirect loop; malformed or materially fabricated structured data; mass duplicate/doorway deployment; mobile/JS failure prevents content or conversion access.
- **HIGH (blocks acceptance):** a primary conversion page has no correct title/canonical/indexability path; primary sitemap/robots contradiction; site-wide broken internal navigation; primary service/location entity facts conflict on visible page vs JSON-LD; significant SSR/client-render mismatch hides core content from normal crawl; widespread 4xx/5xx on intended indexable URLs.
- **HIGH (non-blocking only with explicit written risk acceptance):** a material secondary-page issue with a safe, scheduled remediation.
- **MEDIUM / LOW / INFORMATIONAL:** report, prioritise, and track; they do not silently disappear.

### Required checks

1. indexability, robots/meta robots, canonical, sitemap inclusion;
2. HTTP status and redirect-chain behaviour;
3. title/meta description, semantic heading hierarchy, visible primary content;
4. crawlable internal links, broken links, duplicate URL paths;
5. valid and truthful structured data; visible facts agree with markup;
6. basic image alt/context and mobile rendering;
7. SSR/rendering and JavaScript-console/network failures that affect discoverability;
8. performance/Core Web Vitals implications and conversion UX—not fictional lab guarantees;
9. production-domain correctness versus preview/staging;
10. regression comparison against prior accepted validation when available.

Vantage returns `VANTAGE_SEO_GO` or `VANTAGE_SEO_CHANGES_REQUESTED`, findings by severity, evidence artifacts/URLs, retest scope, and remaining accepted risks. It cannot validate a change it implemented.

## 9. GEO / AI visibility sampling

GEO is repeated visibility sampling, never deterministic rank reporting.

1. Vista creates a client-specific query set from actual customer questions, entities, services, and locations.
2. Query set records intent, locale/language, qualification, and reason for inclusion.
3. Test only engines that are technically and contractually available. Never automate around access controls, scrape prohibited surfaces, or pretend unsupported engines were measured.
4. For each run record: query, engine, date/time, locale/context, business mentioned (yes/no/uncertain), approximate answer context, competitors mentioned, visible citations/sources, response variance, and capture artifact where permitted.
5. Repeat samples on a defined cadence; compare only comparable conditions.
6. Optimise entity clarity, factual extractability, authoritative third-party consistency, useful content, and citations—not LLM keyword stuffing or prompt injection.

## 10. Measurement architecture

### Baseline → iteration loop

```text
Baseline → strategy → approved implementation → Vantage acceptance → deployment
→ dated measurement snapshot → result analysis → opportunity re-score → next roadmap
```

- Preserve raw dated exports/snapshots plus a separate interpretation record.
- Separate **leading** signals (indexation, crawl/status, Search Console impressions, listing consistency, rich-result eligibility) from **lagging** signals (qualified organic conversions, revenue where available).
- Record access limitations and changes to analytics/tracking before comparing periods.
- Do not claim causation from rank/traffic movement without considering seasonality, algorithm changes, campaigns, tracking changes, and sample size.
- Start recurring reviews only after the baseline and first strategy are approved; use a standing Kanban card/history thread rather than disposable daily posts.

## 11. Törökméz pilot plan

**Pilot objective:** prove the generic workflow end-to-end without embedding a single Törökméz fact in a reusable skill.

1. Create `clients/torokmez/seo/` from the approved template.
2. Obtain/record scope, authorised source boundaries, desired conversions, operating locations, and access constraints.
3. Run discovery in the standard order; local SEO is expected to be evaluated, but activation depends on the evidence.
4. Build an evidence register and explicit entity-conflict map; do not trust prior concept work as a source.
5. Produce baseline, opportunity map, strategy, and implementation-ready roadmap.
6. Route approved implementation to the appropriate existing Vion profile(s).
7. Run Vantage SEO validation on agreed live/preview URL; Veto performs evidence/guardrail audit before client-facing strategy acceptance if there are material claims.
8. Capture initial measurement design and review cadence.
9. Record reusable lessons as updates to generic skills/templates only after Veto confirms they contain no client facts.

**Pilot completion criteria:** all workspace sections exist or are explicitly marked N/A; every recommendation maps to evidence; strategy rejects unsupported tactics; at least one approved task is generated with Vantage acceptance criteria; GEO baseline is honestly sampled or marked infeasible; measurement baseline and historic log exist.

## 12. Implementation phases and Kanban graph

### Phase 0 — approval gate (no architecture changes)
- Review this plan, workspace data boundary, external-skill distribution, Vantage blocking thresholds, and Törökméz scope.
- **Definition of done:** explicit approval to create framework artifacts/profile and instantiate the pilot.

### Phase 1 — reusable framework artifacts
- Create architecture/operations docs, the workspace template, and the nine canonical skills in `vion-project`.
- Validate YAML/Markdown/template paths and search the skills for client-specific identifiers.
- **Definition of done:** versioned generic framework with no client data; review passes.

### Phase 2 — profile and validation wiring
- Create Vista from a minimal profile blueprint; set model using Hermes config commands to `openai-codex/gpt-5.6-terra`; configure only required toolsets and canonical `skills.external_dirs`.
- Add Vantage SEO validation addendum and ensure its skills reference the same canonical source directory.
- Confirm Vista has strategy/orchestration boundaries and Vantage has no implementation assignment in SEO acceptance cards.
- **Definition of done:** fresh-profile smoke tests show Vista/Vantage can discover required skills; model/config evidence is captured; no gateway/public-exposure changes.

### Phase 3 — controlled Törökméz onboarding
- Instantiate client workspace from the template and run discovery with bounded specialist delegation.
- **Definition of done:** evidence register, baseline, opportunity model, strategy, and implementation-ready roadmap are complete and reviewed.

### Phase 4 — approved implementation and independent acceptance
- Dispatch only approved roadmap items to the appropriate implementation profiles.
- Vantage validates the agreed target; failures produce new remediation tasks, not retroactive approval.
- **Definition of done:** no unresolved Blocker or acceptance-blocking High findings; validation report linked to action history.

### Phase 5 — measurement and framework hardening
- Capture first post-implementation measurement window; update hypotheses/roadmap without overclaiming causality.
- Extract generic lessons into skills/templates only after client-fact scrub and review.
- **Definition of done:** dated measurement history exists and client #2 can be onboarded without changing the architecture.

### Proposed durable Kanban graph after approval

```text
T1 Vaizen: framework architecture/contract
 ├─ T2 Vulcan: template + canonical skill artifacts
 ├─ T3 Vantage: SEO validation contract and severity acceptance tests
 └─ T4 Veto: evidence/claim/guardrail review
       └─ T5 Vaizen: approval-gate synthesis
             └─ T6 Vista: Törökméz discovery and strategy pilot
                   ├─ T7 implementation profiles: approved roadmap items
                   └─ T8 Vantage: independent SEO acceptance
                         └─ T9 Vista: measurement baseline/review loop
```

Create dependent cards with real parent links; do not spawn implementation before strategy approval or allow Vantage to approve its own work.

## 13. Test and acceptance criteria

### Framework tests

- Canonical skills have valid frontmatter, load successfully from the external skill directory, and contain no client identifiers.
- Workspace-template instantiation creates every contract directory/file and contains no generic methodology duplication.
- Evidence schema examples validate structurally and preserve type/source/confidence/limits.
- Opportunity records require evidence IDs and uncertainty labels.
- Strategy and roadmap templates reject empty evidence references.

### Profile/role tests

- `vista` appears in profile listing and its effective model is `gpt-5.6-terra` on `openai-codex`.
- Vista can load `seo-core`, `seo-discovery`, and assigned domain skills from the canonical directory.
- Vantage can load `seo-validation` and produce an evidence-backed severity report.
- A test task proves an implementation card cannot self-approve and Vantage acceptance is a separate dependency.
- No new core Hermes tool, public port, contact action, listing edit, or recurring job is introduced without explicit approval.

### Pilot acceptance

- Törökméz facts are contained only in its client workspace.
- Each recommendation is traceable to evidence and includes facts/observations/hypotheses distinctly.
- No prohibited tactic appears: keyword stuffing, doorway pages, fake reviews/testimonials/authorship/schema, spam links, mass low-quality AI content, copied competitor content, cloaking, hidden text, misleading locations, AI prompt injection, or unsupported claims.
- Vantage production/preview validation has no unresolved Blocker or blocking High issue.
- Measurement baseline and review protocol are present before results are claimed.

## 14. Risks and deliberate non-goals

- **No automated account creation or unauthorised edits** to Google Business Profile, Bing, Apple Maps, listings, analytics, or Search Console.
- **No generic “publish N blogs/month” machine.** Content exists only when intent, business value, and ability to produce useful original material support it.
- **No rank guarantees or deterministic AI-search reporting.**
- **No hidden public deployment surface.** Use existing private/approved URLs for validation.
- **No client data in shared skills, profile SOULs, Git commit messages, or Kanban prose.**
- **No always-running SEO subagent in v1.** Use task-scoped delegation; introduce automation only after the pilot proves a recurring, measurable need.

## 15. Approval decision required

Approve one of the following after review:

1. **Approve Phases 1–2 only:** build generic framework + Vista/Vantage wiring, then review before onboarding Törökméz.
2. **Approve Phases 1–3:** build framework and run the Törökméz discovery/strategy pilot; implementation remains separately gated.
3. **Revise:** specify changes to the source boundary, model/tool access, validation blocking policy, or pilot scope.

No profile, skill, workspace, Kanban board, recurring job, client research, or implementation change is authorised by this plan alone.
