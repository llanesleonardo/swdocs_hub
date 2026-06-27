# 11 Files vs DB Storage Boundary
## V6 Implementation Readiness Addendum

Document ID: IRP-SCAF-V6-STORAGE-BOUNDARY  
Version: 1.1.0  
Status: Implementation Baseline Candidate  
Applies To: V6 Implementation Readiness Pack

---

# 1. Purpose

This document freezes the storage boundary between:

```text
Files = canonical declarative factory assets
Database = indexed operational intelligence
Object Storage = large immutable artifacts/evidence
Package Registry = promoted versioned asset distribution
Asset Catalog = logical governed view across the above systems
```

This boundary is critical because the factory must remain asset-driven while still supporting queryable lineage, verification history, dependency intelligence, promotion governance, and operational analytics.

---

# 2. Core Architecture Decision

```text
Declarative definitions belong in files.
Operational execution records belong in the database.
Large immutable outputs belong in object storage.
Promoted reusable packages belong in a package registry.
The asset catalog is a governed logical view, not another source of truth.
```

The database shall support the factory.

The database shall NOT become the factory.

---

# 3. Asset Catalog Clarification

The Asset Catalog is a logical governed view composed from:

| Source | Catalog Contribution |
|---|---|
| Git/file asset definitions | Canonical asset contracts, manifests, providers, materializers, telemetry, verification, recipes, templates, patches, and upgrade policies |
| Package registry | Promoted versioned asset packages |
| Operational DB metadata | Asset versions, execution records, dependency edges, provider bindings, lineage, verification results, promotion records, rollback records |
| Object storage | Verification evidence bundles, generated artifacts, snapshots, rollback archives, signed reports |

The Asset Catalog shall NOT be implemented as a separate canonical storage system.

The Asset Catalog may be implemented as:

- database views,
- indexed read models,
- web UI read models,
- search indexes,
- generated catalog pages,
- package registry metadata views.

But the canonical engineering source remains Git/file assets.

---

# 4. Storage Classification Matrix

| Item | Canonical Location | Indexed In DB? | Object Storage? | Reason |
|---|---|---:|---:|---|
| `asset.yaml` | Git/files | Yes, metadata only | No | Asset identity must be reviewable and versioned |
| `contract.yaml` | Git/files | Yes, hash/reference only | No | API/event contracts need diff and PR review |
| `manifest.yaml` | Git/files | Yes, dependency edges derived | No | Composition definition must be source-controlled |
| `provider.yaml` | Git/files | Yes, provider binding metadata | No | Provider implementation contract must be portable |
| `materializer.yaml` | Git/files | Yes, execution metadata | No | Generation rules must be deterministic and reviewable |
| `verification.yaml` | Git/files | Yes, run results only | No | Gate definitions are engineering assets |
| `telemetry.yaml` | Git/files | Yes, event results only | No | Telemetry contract is declarative |
| `blueprint.yaml` | Git/files | Yes, run input/hash | Optional snapshot | Blueprint defines app intent |
| `overlay.yaml` | Git/files | Yes, effective overlay hash | Optional snapshot | Overlay needs deterministic precedence |
| `template.yaml` | Git/files | Yes, metadata/hash | Optional package artifact | Template ownership must be governed by asset |
| `patch.yaml` | Git/files | Yes, metadata/hash | Optional package artifact | Patch definitions must be reviewable and replayable |
| prompts | Git/files | Yes, usage metadata | No | Prompt behavior must be versionable |
| policy definitions | Git/files | Yes, policy decision records | No | Policies require review and promotion |
| patch execution record | DB | N/A | Diff/evidence optional | Patch execution is operational state |
| composition run | DB | N/A | Evidence optional | Dynamic execution state |
| verification run | DB | N/A | Evidence reports | Dynamic verification outcome |
| dependency graph | DB derived from files | N/A | No | Needs traversal, impact analysis, analytics |
| provider compatibility result | DB | N/A | Evidence optional | Runtime/evaluation result |
| telemetry event | DB / telemetry store | N/A | Export optional | Operational event stream |
| generated application artifact | Object storage or generated repository | Yes, metadata only | Yes if bundled | Generated output may be large and immutable |
| snapshot | Metadata in DB | Yes | Yes | Recovery artifact |
| rollback record | DB | N/A | Evidence optional | Operational recovery history |
| promotion record | DB | N/A | Signed artifact optional | Governance history |
| execution log | DB metadata | N/A | Yes if large | Operational evidence |

---

# 5. Files: Canonical Engineering Assets

The following assets shall remain file-based:

```text
contracts
manifests
blueprints
recipes
provider definitions
telemetry schemas
verification profiles
upgrade policies
templates
materializers
prompts
policy definitions
generators
overlay definitions
patch definitions
```

These belong in Git because they require:

- diff visibility
- code review
- branching
- pull requests
- reproducibility
- promotion control
- rollback compatibility
- local development
- package portability

---

# 6. Database: Operational Intelligence

The following records shall be database-managed:

```text
execution runs
operation records
scaffold runs
verification runs
composition history
upgrade executions
rollback history
telemetry events
dependency graphs
asset lineage
artifact lineage
provider compatibility results
promotion records
deployment records
asset usage analytics
execution log metadata
patch execution records
```

These belong in PostgreSQL because they require:

- indexed querying
- operational history
- dependency traversal
- lineage traversal
- impact analysis
- compatibility analytics
- execution analytics
- audit queries

---

# 7. Required Source Reference Fields

Every DB record derived from a file-based asset shall carry source-reference fields.

Required fields:

```text
git_repo
git_ref
file_path
content_hash
schema_version
```

Minimum tables requiring source references:

| Table | Source Reference Purpose |
|---|---|
| `asset_versions` | Links indexed asset metadata back to canonical `asset.yaml` |
| `provider_bindings` | Links provider binding result back to provider/contract source |
| `artifact_lineage` | Links generated artifact to file inputs |
| `verification_results` | Links evidence to verified definitions |
| `dependency_edges` | Links graph edges back to manifest source |
| `patch_execution_records` | Links patch execution to patch definition |
| `template_usage_records` | Links generated artifacts to template definition |

Rule:

```text
No DB-derived asset metadata is valid unless it can point back to the exact Git ref, file path, content hash, and schema version that produced it.
```

---

# 8. Object Storage: Immutable Large Artifacts

The following shall be stored in object storage:

```text
generated application bundles
verification reports
telemetry exports
snapshots
rollback archives
large logs
evidence bundles
promotion packages
patch diff bundles
```

Object storage records shall be referenced from the operational database by URI and hash.

Generated artifacts shall live in object storage or generated repositories.

The DB stores only metadata, lineage, hashes, and object URIs.

---

# 9. Package Registry: Promoted Asset Distribution

The package registry shall store promoted, versioned, reusable factory asset packages.

A promoted package may include:

```text
asset.yaml
contracts/
manifests/
providers/
materializers/
telemetry/
verification/
recipes/
templates/
patches/
upgrade-policies/
```

The package registry is NOT the working source of truth.

The working source of truth remains Git.

The package registry is the distribution channel for promoted assets.

---

# 10. Patch Storage Rule

Patch definitions and patch executions shall be separated.

| Patch Item | Location |
|---|---|
| Patch definition | Git/files |
| Patch execution record | DB |
| Patch diff/evidence bundle | Object storage |
| Patch lineage | DB |

Patch definitions describe what is allowed.

Patch executions record what happened.

Patch evidence proves what changed.

---

# 11. Execution Log Rule

Large execution logs shall be stored in object storage.

The DB shall store only:

- log metadata,
- log level summary,
- operation ID,
- run ID,
- object URI,
- content hash,
- retention metadata.

If detailed log search is needed later, logs may be indexed into a dedicated logging system.

---

# 12. Forbidden Storage Decisions

The MVP shall NOT:

| Forbidden Decision | Reason |
|---|---|
| Store canonical asset definitions only in DB | Destroys Git-based reviewability and reproducibility |
| Use files as the only source of execution history | Makes querying and lineage painful |
| Store large generated artifacts directly in Postgres | Bloats operational DB and harms query performance |
| Treat object storage as the asset catalog | Weak queryability and governance |
| Treat the asset catalog as a separate source of truth | Creates source-of-truth conflict |
| Introduce Neo4j before Postgres graph queries fail | Premature complexity |
| Make runtime telemetry the source of asset truth | Confuses operational evidence with engineering definition |

---

# 13. Derived Metadata Rule

The database may store derived metadata from files, including:

- asset ID
- asset version
- asset status
- provider IDs
- contract IDs
- dependency edges
- hashes
- Git refs
- package refs
- compatibility summaries

But the DB must preserve a reference back to the canonical file source:

```text
git_repo
git_ref
file_path
content_hash
schema_version
```

---

# 14. Dependency Graph Rule

Dependency graphs shall be persisted in PostgreSQL as derived operational intelligence.

Reason:

```text
File traversal is good for loading definitions.
Database graph edges are better for impact analysis.
```

Required dependency graph use cases:

| Query | Needed For |
|---|---|
| Which applications use `auth-core`? | Upgrade impact analysis |
| Which provider versions failed verification in the last 90 days? | Provider risk analysis |
| Which assets depend on `tenant-core`? | Change planning |
| Which generated artifacts came from this materializer? | Lineage |
| Which rollback touched this asset version? | Recovery audit |
| Which patch executions touched generated app A? | Patch governance |
| Which templates generated files later rolled back? | Template risk analysis |

---

# 15. MVP Storage Stack

| Layer | MVP Technology |
|---|---|
| Canonical asset definitions | Git/files |
| Operational metadata | PostgreSQL |
| Large artifacts/evidence | S3-compatible object storage |
| Search | PostgreSQL FTS initially |
| Dependency graph | PostgreSQL recursive queries |
| Package distribution | Package registry later, local packages first |
| Asset catalog | Logical read model across Git, DB, package metadata, evidence |

---

# 16. Contract Freeze Checklist

Before production implementation begins, answer YES to every item:

| Item | Freeze Question | Status |
|---|---|---|
| FS-001 | Are all canonical asset types file-based? | Accepted |
| FS-002 | Are DB records clearly operational/derived? | Accepted |
| FS-003 | Are object storage artifact categories defined? | Accepted |
| FS-004 | Are package registry responsibilities separated from Git? | Accepted |
| FS-005 | Are forbidden storage decisions accepted? | Accepted |
| FS-006 | Are dependency graph tables accepted? | Accepted |
| FS-007 | Are asset hashes/Git refs required in DB records? | Accepted |
| FS-008 | Are promotion and rollback records DB-managed? | Accepted |
| FS-009 | Is the Asset Catalog defined as a logical view, not source of truth? | Accepted |
| FS-010 | Are patch definitions separated from patch executions? | Accepted |

---

# 17. Final Storage Principle

```text
Files preserve engineering truth.
PostgreSQL preserves operational intelligence.
Object storage preserves large immutable evidence.
The package registry distributes promoted packages.
The Asset Catalog is the governed view across all of them.
The kernel preserves the boundary.
```
