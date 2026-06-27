# 11 Files vs DB Storage Boundary
## V6 Implementation Readiness Addendum

Document ID: IRP-SCAF-V6-STORAGE-BOUNDARY  
Version: 1.0.0  
Status: Contract Freeze Candidate  
Applies To: V6 Implementation Readiness Pack

---

# 1. Purpose

This document freezes the storage boundary between:

```text
Files = canonical declarative factory assets
Database = indexed operational intelligence
Object Storage = large immutable artifacts/evidence
Package Registry = promoted versioned asset packages
```

This boundary is critical because the factory must remain asset-driven while still supporting queryable lineage, verification history, dependency intelligence, and operational analytics.

---

# 2. Core Architecture Decision

```text
Declarative definitions belong in files.
Operational execution records belong in the database.
Large immutable outputs belong in object storage.
Promoted reusable packages belong in a package registry.
```

The database shall support the factory.

The database shall NOT become the factory.

---

# 3. Storage Classification Matrix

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
| templates | Git/files | Yes, metadata/hash | Optional package artifact | Templates are governed capability artifacts |
| patches | Git/files or generated patch files | Yes, patch history | Yes if large | Patches need replay, reversibility, and diff visibility |
| prompts | Git/files | Yes, usage metadata | No | Prompt behavior must be versionable |
| policy definitions | Git/files | Yes, policy decision records | No | Policies require review and promotion |
| composition run | DB | N/A | Evidence optional | Dynamic execution state |
| verification run | DB | N/A | Evidence reports | Dynamic verification outcome |
| dependency graph | DB derived from files | N/A | No | Needs traversal, impact analysis, analytics |
| provider compatibility result | DB | N/A | Evidence optional | Runtime/evaluation result |
| telemetry event | DB / telemetry store | N/A | Export optional | Operational event stream |
| generated application artifact | Metadata in DB | Yes | Yes | Output may be large and immutable |
| snapshot | Metadata in DB | Yes | Yes | Recovery artifact |
| rollback record | DB | N/A | Evidence optional | Operational recovery history |
| promotion record | DB | N/A | Signed artifact optional | Governance history |
| execution log | DB metadata | N/A | Yes if large | Operational evidence |

---

# 4. Files: Canonical Engineering Assets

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

# 5. Database: Operational Intelligence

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
execution logs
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

# 6. Object Storage: Immutable Large Artifacts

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
```

Object storage records shall be referenced from the operational database by URI and hash.

---

# 7. Package Registry: Promoted Asset Distribution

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
upgrade-policies/
```

The package registry is NOT the working source of truth.

The working source of truth remains Git.

The package registry is the distribution channel for promoted assets.

---

# 8. Forbidden Storage Decisions

The MVP shall NOT:

| Forbidden Decision | Reason |
|---|---|
| Store canonical asset definitions only in DB | Destroys Git-based reviewability and reproducibility |
| Use files as the only source of execution history | Makes querying and lineage painful |
| Store large generated artifacts directly in Postgres | Bloats operational DB and harms query performance |
| Treat object storage as the asset catalog | Weak queryability and governance |
| Introduce Neo4j before Postgres graph queries fail | Premature complexity |
| Make runtime telemetry the source of asset truth | Confuses operational evidence with engineering definition |

---

# 9. Derived Metadata Rule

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

# 10. Dependency Graph Rule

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

---

# 11. MVP Storage Stack

| Layer | MVP Technology |
|---|---|
| Canonical asset definitions | Git/files |
| Operational metadata | PostgreSQL |
| Large artifacts/evidence | S3-compatible object storage |
| Search | PostgreSQL FTS initially |
| Dependency graph | PostgreSQL recursive queries |
| Package distribution | Package registry later, local packages first |

---

# 12. Contract Freeze Checklist

Before production implementation begins, answer YES to every item:

| Item | Freeze Question | Status |
|---|---|---|
| FS-001 | Are all canonical asset types file-based? | Pending Review |
| FS-002 | Are DB records clearly operational/derived? | Pending Review |
| FS-003 | Are object storage artifact categories defined? | Pending Review |
| FS-004 | Are package registry responsibilities separated from Git? | Pending Review |
| FS-005 | Are forbidden storage decisions accepted? | Pending Review |
| FS-006 | Are dependency graph tables accepted? | Pending Review |
| FS-007 | Are asset hashes/Git refs required in DB records? | Pending Review |
| FS-008 | Are promotion and rollback records DB-managed? | Pending Review |

---

# 13. Final Storage Principle

```text
Files preserve engineering truth.
PostgreSQL preserves operational intelligence.
Object storage preserves large immutable evidence.
The kernel preserves the boundary.
```
