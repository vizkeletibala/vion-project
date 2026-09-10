# Törökméz concepts — deployment audit

**Audited:** 2026-09-10 UTC
**Host identity observed:** `PAKS4`; Tailscale self name `paks4-1`
**Scope:** read-only inspection. No source, Tailscale Serve, container, service, or deployment configuration was changed.

## Executive verdict

The Aurora concept is currently reachable privately over Tailnet and the served document exactly matches the available Aurora source `index.html`. The original Törökméz concept and XIII business concept have no Tailscale Serve route. The review deployment is **operational but fragile**: its server listener is loopback-only, but the serving process is outside this audit namespace and no managed-service ownership/reboot persistence could be verified.

A material handoff-path discrepancy exists: all three paths supplied under `/home/baelint/.hermes/workspace/experiments/` are absent on the audited environment. Matching source trees are instead present at `/opt/data/workspace/experiments/`.

## Site inventory and state

| Site | Audited local source path | Public URL | Serving state | Current validation | Recommendation |
|---|---|---|---|---|---|
| Original Törökméz concept | `/opt/data/workspace/experiments/torokmez-unofficial-concept` | None confirmed | No Tailscale route; no dedicated serving process identified | `python3 validate.py` and `node --check script.js`: PASS | Keep private; correct the stale handoff path. |
| Törökméz Aurora concept | `/opt/data/workspace/experiments/torokmez-aurora-concept` | `https://paks4-1.tail276347.ts.net:8443/` | Tailscale Serve `:8443` → `http://127.0.0.1:4173` | `python3 validate.py` and `node --check script.js`: PASS | Fine for Tailnet review; use a managed service/container before durable hosting. |
| XIII business concept | `/opt/data/workspace/experiments/xiii-business-concept` | None confirmed | No Tailscale route or dedicated serving process identified | `python3 validate.py` and `node --check menu.js`: PASS | Keep private; correct the stale handoff path. |

### Source inventory

- Both Törökméz concepts contain `README.md`, `index.html`, `styles.css`, `script.js`, `validate.py`, `serve.py`, two local image assets, and QA image artifacts.
- XIII contains `README.md`, `index.html`, `styles.css`, `menu.js`, and `validate.py`.
- None of the three source directories is a Git working tree in the audited filesystem.

## Aurora live verification

- External Tailnet request to `https://paks4-1.tail276347.ts.net:8443/` returned **HTTP/2 200**.
- Served title: `Törökméz — Aurora stílusú független koncepciótanulmány`.
- Served body contains `class="aurora-variant"` and the repeated independent/unofficial disclosure.
- The external response and `http://127.0.0.1:4173/` both identified `SimpleHTTP/0.6 Python/3.12.3`.
- SHA-256 of the served local response body exactly matched `/opt/data/workspace/experiments/torokmez-aurora-concept/index.html`:
  `dc70ff4fb86c155640082b268bddc2fa6c2855a8aa29f1cb69111348c4147b2a`.
- `/proc/net/tcp` showed the port-4173 listener bound as `127.0.0.1:4173` (not an IPv6 or non-loopback listener). The source `serve.py` likewise binds `ThreadingHTTPServer(("127.0.0.1", 4173), ...)`.

## Tailscale Serve map

Observed status reports all routes as **tailnet only**.

### Törökméz route

- `https://paks4-1.tail276347.ts.net:8443/` → `http://127.0.0.1:4173`

### Unrelated routes

- Root host `/` → Hermes dashboard at `127.0.0.1:9119`
- Root host `/_next`, `/portfolio`, `/portfolio/_next`, `/favicon.ico` → `127.0.0.1:3001` portfolio application/assets
- Root host `/hermes` → `127.0.0.1:9119`
- Root host `/review-artifacts` → `127.0.0.1:9120`
- Root host `/vion-deploy-architecture` → `127.0.0.1:3120/vion-deploy-architecture.html`
- `https://paks4-1.tail276347.ts.net:9443/` → Hermes Command Center at `127.0.0.1:9121`

No Tailscale route collision with Aurora was observed: it has its own `:8443` listener/Serve mapping.

## Fragility and limitations

1. **HIGH — no confirmed process lifecycle management.** The review server responds on loopback, but no visible `python3 serve.py` process, systemd unit, or process owning the socket could be attributed from the audit container/PID namespace. The listener is therefore likely managed outside the audit namespace. Reboot persistence, restart policy, and the actual owner cannot be proven here.
2. **MEDIUM — stale handoff source paths.** `/home/baelint/.hermes/workspace/experiments/...` does not exist. The actual visible sources are under `/opt/data/workspace/experiments/...`; scripts relying on the handoff paths will fail.
3. **MEDIUM — source directories are not Git working trees.** The live Aurora document matched the visible source at audit time, but there is no repository status/commit provenance for rollback or deployment traceability.
4. **INFORMATIONAL — tooling visibility limitation.** `ss`, `fuser`, and `lsof` are unavailable in this audit environment. `/proc/net/tcp` proved loopback binding, but not process ownership; the listener socket had no owning PID visible in this namespace.
5. **INFORMATIONAL — privacy posture is deliberate.** Aurora validation confirms no form action, local reset/prevented submit behavior, no remote media, no analytics/storage/network patterns, `noindex,nofollow`, no-store, and clear independent/unofficial disclosure. This is appropriate for a private review site, not a production restaurant service.

## Recommended next actions

1. Update the operational handoff to point to `/opt/data/workspace/experiments/...` or otherwise document the mount/namespace boundary truthfully.
2. Before a review must survive reboot, place Aurora behind an explicit managed unit/container with an owner, restart policy, health check, and documented working directory. Do not make that deployment change without approval.
3. Keep all concepts Tailnet-only and retain the independent/unofficial and no-data-submission safeguards until an actual client engagement authorises a production build.
4. Before sales/demo use, capture the serving process owner and lifecycle from the host namespace that owns port 4173; this audit container cannot see it.
