# Draft data contracts
Proposed field names below are not approved schemas. Validate against WEB index before implementation.
- Project: stable projectId, slug, aliases, maturity, maintenance, source IDs. Brand sync conflict requires review.
- Release: projectId, originalVersion, channel, compatibility, source records, files with hashes and provenance. Distinct files remain distinct.
- Relationship: stable ID, source/target IDs and version constraints, direction, type, environment, maturity, evidence.
- Content AST: contentId, version, locale, translation status, typed whitelisted nodes, source provenance, resource references. HTML and Flutter share the same AST.
- Snapshot: schemaVersion, snapshotId, source revisions, hashes, createdAt, immutable artifacts and atomic current pointer.
- Export: versioned manifest, project/release/dependencies/compatibility/relationships and optional knowledge data, source SHA and hashes.
- API: versioned REST/OpenAPI, schema validation, server authorization, public read only approved data.
No executable JSON Schema or OpenAPI is asserted complete; exact field types and fixtures remain implementation review tasks.
