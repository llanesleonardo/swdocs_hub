# 13 Review and Freeze Assessment
## Files vs DB + Factory Assets Addenda

Document ID: IRP-SCAF-V6-REVIEW-001  
Version: 1.0.0  
Status: Review Complete — Changes Required Before Freeze

---

# 1. Executive Verdict

The two new addenda are architecturally correct and should remain in the V6 Implementation Readiness Pack.

However, they should NOT be marked fully frozen yet.

They are ready for **controlled revision**, not production implementation freeze.

## Overall Decision

| Document | Verdict | Freeze Status |
|---|---|---|
| `11_Files_vs_DB_Storage_Boundary.md` | Architecturally sound | Accept with required amendments |
| `12_Factory_Assets_Contract_Freeze.md` | Strong and directionally correct | Accept with required amendments |
| Starter schemas | Useful baseline | Needs consistency pass |
| Current pack as implementation baseline | Close | Not fully frozen yet |

---

# 2. What Is Strong

## 2.1 Files vs DB Boundary

The core rule is correct:

```text
Files = canonical declarative factory assets
Database = operational intelligence
Object Storage = immutable large evidence/artifacts
Package Registry = promoted versioned distribution
```

This is the right architecture.

It prevents the biggest possible mistake:

```text
Do not make the database the factory.
```

The document correctly protects:
- Git reviewability
- diffability
- reproducibility
- package portability
- lineage querying
- dependency traversal
- operational analytics

## 2.2 Factory Assets Freeze

The factory asset model is also correct.

The document correctly treats assets as governed capability packages, not random templates.

It preserves the proper asset anatomy:

```text
contracts
manifests
provider adapters
materializers
verification profiles
telemetry contracts
upgrade policies
composition recipes
templates
patches
```

It also correctly freezes:
- lifecycle states
- deterministic materializer rules
- overlay order
- template ownership
- patch governance
- blocking verification gates
- promotion requirements

---

# 3. Required Changes Before Freeze

These are not cosmetic. These should be fixed before hands-on production implementation.

---

# 4. Required Changes — Files vs DB Boundary

## CHANGE-FS-001 — Clarify Asset Catalog Ownership

### Problem

The document says files are source of truth and package registry distributes promoted packages. That is correct.

But earlier factory architecture also talks about a governed asset catalog. The current addendum does not clearly define whether the asset catalog is:

- a DB table,
- a package registry,
- a Git view,
- or a logical view across all of them.

### Required Fix

Add this rule:

```text
The Asset Catalog is a logical governed view composed from:
- Git/file asset definitions,
- promoted package registry records,
- operational DB metadata,
- verification and promotion evidence.
The Asset Catalog is not a separate canonical storage system.
```

### Freeze Impact

Required before freeze.

---

## CHANGE-FS-002 — Strengthen DB Reference Back to Files

### Problem

The boundary document correctly says DB records must preserve:

```text
git_repo
git_ref
file_path
content_hash
schema_version
```

But the SQL schema does not consistently require these fields on all asset-derived tables.

### Required Fix

Add these fields to asset-derived metadata tables:

```sql
git_repo text,
git_ref text,
file_path text,
content_hash text not null,
schema_version text not null
```

At minimum, add them to:

- `asset_versions`
- `provider_bindings`
- `artifact_lineage`
- `verification_results`

### Freeze Impact

Required before freeze.

---

## CHANGE-FS-003 — Enforce Operation Record Immutability

### Problem

The SQL schema has:

```sql
immutable boolean not null default true
```

But this does not actually enforce immutability.

A developer could still update rows unless DB permissions or triggers prevent it.

### Required Fix

Add one of these:

1. append-only DB trigger,
2. restricted DB permissions,
3. immutable event table pattern,
4. signed operation record hash chain.

Minimum MVP rule:

```text
Completed operation records shall not be updated.
Corrections must be inserted as new operation records.
```

### Freeze Impact

Required before freeze.

---

## CHANGE-FS-004 — Separate Patch Definitions from Patch Executions

### Problem

The storage matrix says patches may be files or generated patch files. That is too loose.

### Required Fix

Use this split:

| Patch Item | Location |
|---|---|
| Patch definition | Git/files |
| Patch execution record | DB |
| Patch diff/evidence bundle | Object storage |
| Patch lineage | DB |

### Freeze Impact

Required before freeze.

---

## CHANGE-FS-005 — Clarify Generated Artifact Location

### Problem

The matrix says generated application artifact has canonical location as DB metadata. That can be misunderstood.

### Required Fix

Use:

```text
Generated artifacts live in object storage or generated repositories.
The DB stores metadata, lineage, hashes, and object URIs only.
```

### Freeze Impact

Required before freeze.

---

## CHANGE-FS-006 — Add Execution Log / Evidence Table or Explicit Object-Only Rule

### Problem

The document lists execution logs as DB-managed operational records, but the SQL schema does not define an `execution_logs` table.

### Required Fix

Either:

Option A — add table:

```sql
execution_logs (
  log_id,
  run_id,
  operation_id,
  log_level,
  message,
  object_uri,
  created_at
)
```

Or Option B — explicitly state:

```text
Large logs are stored in object storage. DB stores log metadata only through artifact_lineage.
```

### Freeze Impact

Required before freeze.

---

# 5. Required Changes — Factory Assets Contract Freeze

## CHANGE-ASSET-001 — Distinguish Minimal Asset vs Promoted Asset

### Problem

The document says every promoted factory asset shall contain many folders.

That is mostly correct, but the review questions say the smallest valid asset is:

```text
asset.yaml + manifest.yaml + contract.yaml
```

That creates ambiguity.

### Required Fix

Add maturity levels:

| Asset Level | Required Minimum |
|---|---|
| Experimental asset | `asset.yaml`, draft `contract.yaml`, draft `manifest.yaml` |
| Candidate asset | plus provider expectations, verification draft |
| Verified asset | plus provider, materializer, telemetry, verification, lineage |
| Promoted asset | plus promotion record, immutable version, upgrade policy |

### Freeze Impact

Required before freeze.

---

## CHANGE-ASSET-002 — Make Some Directories Required-but-Empty or Optional

### Problem

Not every MVP asset may need patches, templates, or upgrade policies on day one.

But every promoted asset should declare whether those concerns are present or not.

### Required Fix

Add this rule:

```text
A promoted asset must either provide the directory/artifact or explicitly declare "notApplicable" in asset.yaml.
```

Example:

```yaml
optionalArtifacts:
  patches: notApplicable
  templates: required
  upgradePolicies: required
```

### Freeze Impact

Required before freeze.

---

## CHANGE-ASSET-003 — Add Missing Template and Patch Schemas

### Problem

The freeze document governs templates and patches, but the schema folder does not yet include:

```text
template.yaml
patch.yaml
```

### Required Fix

Add starter schemas:

```text
schemas/template.yaml
schemas/patch.yaml
```

### Freeze Impact

Required before freeze.

---

## CHANGE-ASSET-004 — Fix Verification Gate Mismatch

### Problem

`provider.yaml` references:

```text
secret-resolution
```

But the verification catalog does not define a `secret-resolution` gate.

### Required Fix

Either:

Option A — add `secret-resolution` to the verification catalog.

Recommended.

Or Option B — remove it from `provider.yaml`.

Recommended gate:

| Gate | Blocking | Purpose |
|---|---:|---|
| `secret-resolution` | Yes | Validate required secrets/config keys are declared and resolvable without exposing values |

### Freeze Impact

Required before freeze.

---

## CHANGE-ASSET-005 — Align Verification Input Paths

### Problem

`verification.yaml` uses:

```yaml
- manifest.yaml
- contract.yaml
```

But the asset structure uses:

```text
manifests/manifest.yaml
contracts/contract.yaml
```

### Required Fix

Update verification inputs to match actual filesystem paths.

### Freeze Impact

Required before freeze.

---

## CHANGE-ASSET-006 — Expand `asset.yaml` Artifact References

### Problem

`asset.yaml` currently references contracts, manifests, telemetry, and verification only.

It should also reference:

- providers
- materializers
- overlays
- recipes
- upgrade policies
- templates
- patches

### Required Fix

Update `asset.yaml` artifact references.

### Freeze Impact

Required before freeze.

---

# 6. Recommended Changes — Not Blocking

These should be done soon, but they do not block initial coding if the team accepts the risk.

## REC-001 — Complete Kernel OpenAPI Request/Response Schemas

The current `kernel-api.yaml` is a good operation inventory, but not yet a complete OpenAPI contract.

Missing:
- request bodies
- response bodies per operation
- error responses
- path parameter definitions
- authentication/security schemes

## REC-002 — Add Example Valid Asset Package

Create a full example:

```text
factory-assets/auth-core/
```

with every starter file filled in.

## REC-003 — Add Contract Test Fixtures

Add test fixtures for:
- valid asset
- invalid manifest
- dependency cycle
- provider mismatch
- overlay conflict
- failed materializer determinism

## REC-004 — Add Approval Record Schema

Promotion and AI-agent governance need an approval record schema.

Suggested file:

```text
schemas/approval-record.schema.json
```

## REC-005 — Add Policy Decision Record Schema

Since policy decisions may block execution, add:

```text
schemas/policy-decision.schema.json
```

---

# 7. Freeze Checklist Review

## 7.1 Files vs DB Checklist

| Item | Review Decision | Notes |
|---|---|---|
| FS-001 | Accept | Correct: canonical assets are file-based |
| FS-002 | Accept with changes | DB records are operational/derived, but SQL must include file refs consistently |
| FS-003 | Accept | Object storage categories are correct |
| FS-004 | Accept with clarification | Package registry must be distribution, not source of truth |
| FS-005 | Accept | Forbidden decisions are correct |
| FS-006 | Accept with changes | Dependency graph tables exist, but need stronger content hash/source refs |
| FS-007 | Needs change | Git refs/hashes must be enforced in DB schema |
| FS-008 | Accept | Promotion and rollback records are DB-managed |

## 7.2 Factory Asset Checklist

| Contract | Review Decision | Notes |
|---|---|---|
| `asset.yaml` | Needs change | Add providers/materializers/overlays/recipes/upgrade/templates/patch refs |
| `contract.yaml` | Accept for MVP | Good starter contract |
| `manifest.yaml` | Accept for MVP | Good starter manifest |
| `provider.yaml` | Needs change | References undefined `secret-resolution` gate |
| `materializer.yaml` | Accept with caution | Good, but should later define sandbox/permissions |
| `overlay.yaml` | Accept for MVP | Good minimal overlay contract |
| `verification.yaml` | Needs change | Fix paths and add secret-resolution |
| `telemetry.yaml` | Accept for MVP | Good baseline |
| `upgrade.yaml` | Accept for MVP | Good starter upgrade policy |
| `recipe.yaml` | Accept for MVP | Good starter recipe |
| template ownership rules | Needs schema | Add `template.yaml` |
| patch governance rules | Needs schema | Add `patch.yaml` |

---

# 8. Freeze Decision

## Current Freeze Decision

```text
DO NOT freeze as final yet.
Freeze as Review Candidate v2.
Apply required changes.
Then freeze as Implementation Baseline v1.
```

## Reason

The architecture is right.

The remaining issues are contract consistency issues, not architecture direction issues.

That is good news.

---

# 9. Implementation Readiness Rating

| Area | Rating |
|---|---|
| Architecture direction | Strong |
| Files vs DB separation | Strong |
| Factory asset model | Strong |
| Deterministic generation governance | Strong |
| Schema consistency | Medium |
| DB enforcement | Medium |
| API implementation readiness | Medium-Low |
| Production coding readiness | Not yet |
| Prototype/MVP skeleton readiness | Yes, after required fixes |

---

# 10. Recommended Next Action

Create a corrected pack version:

```text
V6 Implementation Readiness Pack v3
```

with:

1. revised Files vs DB boundary,
2. revised Factory Assets freeze,
3. updated `asset.yaml`,
4. updated `verification.yaml`,
5. updated `provider.yaml`,
6. new `template.yaml`,
7. new `patch.yaml`,
8. optional SQL patch for source refs and immutability,
9. updated freeze status table.

---

# 11. Final Assessment

The two new documents are the right documents.

They should stay separate.

They solve two different problems:

```text
Files vs DB = storage authority boundary.
Factory Assets = reusable capability package contract.
```

Do not merge them.

Fix the contract inconsistencies, then freeze them.

After that, you can safely start Sprint 1 without building chaos.
