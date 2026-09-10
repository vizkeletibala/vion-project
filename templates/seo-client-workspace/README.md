# SEO workspace: <client-slug>

> Operational client data belongs here. Keep it outside the reusable framework repository unless an explicit data-handling agreement says otherwise.

## Engagement

- Workspace owner: `<owner>`
- Strategy owner: `<strategy-owner>`
- Independent validator: `<validator>`
- Engagement status: `DRAFT | ACTIVE | PAUSED | CLOSED`
- Approved domain(s)/surface(s): `<scope>`
- Approved markets/locales: `<scope>`
- Primary objective: `<objective>`
- Primary conversions: `<conversions>`
- Start date: `YYYY-MM-DD`
- Next review: `YYYY-MM-DD`

## Consent, access, and data boundary

- Authorised sources/systems: `<list-or-workspace-relative-reference>`
- Explicitly excluded sources/systems: `<list>`
- Actions requiring separate approval: crawl expansion, login, contact, review solicitation, listing edit, publication, deployment, paid-tool purchase, or `<other>`
- Credential location (reference only; never secret value): `<approved-secret-store-reference>`
- Personal-data minimisation rule: `<rule>`
- Retention/deletion rule: `<rule>`
- Sharing/access restriction: `<rule>`
- Stop conditions: `<conditions>`

## Workspace index

- `business-profile.yaml` — sourced business facts, conversions, markets, and constraints
- `discovery/` — intake, source log, and evidence register
- `competitors/` — candidate and comparison records
- `keyword-map/` — intent clusters and opportunity records
- `entity-map/` — entity relationships and factual conflicts
- `baseline/` — dated technical, search, local, content, and GEO starting points
- `strategy/` — diagnosis, choices, assumptions, and decisions
- `roadmap/` — approved implementation-ready tasks
- `measurements/` — immutable snapshots and interpretation records
- `experiments/` — hypotheses, interventions, expected signals, and results
- `history/` — append-only decisions, actions, and validation events
- `validation/` — independent acceptance reports and retests

## Working rules

The governing framework contracts are versioned at `/opt/data/workspace/repos/vion-project/docs/architecture/seo-client-workspace.md` and `/opt/data/workspace/repos/vion-project/docs/operations/seo-client-workspace.md`. Copy record templates to dated or ID-named files before populating them. Never overwrite raw evidence or silently change a prior decision; append a correction or superseding record.
