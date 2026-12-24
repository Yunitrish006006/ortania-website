# Ortania Website Master Specification v1.0 — Reconstructed Baseline
Normative decision summaries: [527-ID index](REQUIREMENTS_INDEX.md). Original wording unavailable; do not claim verbatim recovery. Later amendments take precedence. Open questions must not be silently resolved.
## Architecture
Flutter Wasm with JS/CanvasKit fallback and independent semantic HTML generator sharing a typed Content AST. Provider host, pure Dart domain, go_router, user_ui_settings adapter. Modular monolith, Dart Pub Workspaces, TypeScript Cloudflare API and Integration Workers, D1/R2/KV/Queues/Cron. Public anonymous browsing, protected admin Access/RBAC.
## Product
Bilingual ecosystem site, mod pages, versioned knowledge, downloads, dependency resolver, ecosystem graph and integrations, public issue mirror. GitHub and Modrinth source evidence, approved Workspace exports, immutable snapshots and atomic publication. No JAR mirroring or private data publication.
## Quality
WCAG 2.2 AA, CWV targets per WEB-317, reproducible builds, browser fallback, risk-based CI, privacy, security and recovery. No verified claim without evidence.
## Governance
GitHub Flow, protected main, conventional commits, independent SemVer, ADRs, WEB traceability. No upstream changes without separate approval.
## Open inputs
Original wording, initial brand sync exception WEB-192, exact canonical locale policy, actual source IDs/releases/licenses, package pins and reuse verification, budgets/RPO/RTO, Cloudflare staging target and login. See index for all individual requirements.
