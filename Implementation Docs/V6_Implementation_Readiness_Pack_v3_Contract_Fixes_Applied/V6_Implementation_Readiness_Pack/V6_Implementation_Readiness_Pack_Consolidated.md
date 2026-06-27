# V6 Implementation Readiness Pack - Consolidated Document



---

# V6 Implementation Readiness Pack
## Unified SaaS Capability Asset Factory

Document ID: IRP-SCAF-V6-001  
Version: 1.0.0  
Status: Draft Baseline  
Purpose: Bridge the V6 CONOPS/SRD/TSD architecture package into implementation-ready contracts.

---

## 1. What This Pack Is

This pack freezes the first implementation contracts for the SaaS Capability Asset Factory.

It exists because the V6 CONOPS, SRD, and TSD are strong enough to prevent architectural confusion, but not specific enough to prevent implementation drift.

The pack defines:

1. Architecture Decision Records
2. Kernel API specification
3. Asset and manifest schemas
4. Operational database schema
5. Telemetry and event schema
6. Verification gate catalog
7. CLI command specification
8. MVP implementation roadmap
9. Traceability matrix
10. First sprint backlog
11. Frozen starter implementation contracts

---

## 2. Source Inputs Consolidated

This pack incorporates the following prior documents and review findings:

| Source Family | Incorporated Content |
|---|---|
| V6 Unified CONOPS/SRD/TSD | Main architecture, requirement categories, traceability model |
| Implementation Architecture V1/V2 | Executable asset standards, schemas, dependency resolution, overlays, materializers |
| Runtime Operations CONOPS/SRD/TSD | Deployment, observability, policy, secrets, tenant operations, reliability |
| Missing SaaS Platform Components | API gateway, search, realtime, workflow, admin/support, secrets/config, observability, policy, AI, analytics |
| Alignment Assessments | Traceability gaps, missing implementation specs, weak TSD closure |
| Fair Technical Review | Need for ICD, manifest specification, data definition, verification design, operator contracts |
| Innovation Lab Governance | Controlled capability engineering, bounded agent execution, architectural memory, promotion lifecycle |

---

## 3. Pack Structure

```text
V6_Implementation_Readiness_Pack/
  README.md
  01_Architecture_Decision_Records.md
  02_Kernel_API_Spec.md
  03_Asset_Manifest_and_Contract_Schemas.md
  04_Operational_Database_Schema.md
  04_Operational_Database_Schema.sql
  05_Telemetry_and_Event_Schema.md
  06_Verification_Gate_Catalog.md
  07_CLI_Command_Spec.md
  08_MVP_Implementation_Roadmap.md
  09_Traceability_Matrix.md
  10_First_Sprint_Backlog.md
  adrs/
  schemas/
```

---

## 4. Baseline Rule

No implementation should begin until these contracts are reviewed and accepted:

```text
schemas/asset.yaml
schemas/manifest.yaml
schemas/contract.yaml
schemas/provider.yaml
schemas/materializer.yaml
schemas/verification.yaml
schemas/telemetry.yaml
schemas/kernel-api.yaml
schemas/operation-record.schema.json
```

---

## 5. Implementation Philosophy

```text
Start narrow.
Make asset contracts executable.
Prove deterministic generation.
Record every operation.
Avoid distributed platform expansion until composition works.
```

The first MVP is not the full platform.

The first MVP is a deterministic asset composition engine that can generate two applications from shared reusable assets.


---

## 6. Added Storage and Factory Asset Freeze Addenda

The readiness pack now includes two additional freeze documents:

| File | Purpose |
|---|---|
| `11_Files_vs_DB_Storage_Boundary.md` | Freezes what belongs in files, DB, object storage, and package registry |
| `12_Factory_Assets_Contract_Freeze.md` | Freezes the governed factory asset anatomy, lifecycle, and promotion rules |

Additional starter contracts were also added:

| Schema | Purpose |
|---|---|
| `schemas/upgrade.yaml` | Upgrade policy contract |
| `schemas/recipe.yaml` | Composition recipe contract |


---

## 7. V3 Contract Consistency Fixes

The v3 pack applies the post-review fixes required before freeze:

| Fix | Artifact |
|---|---|
| Asset Catalog clarified as logical governed view | `11_Files_vs_DB_Storage_Boundary.md` |
| Source-reference fields required | `11_Files_vs_DB_Storage_Boundary.md`, `04a_Operational_Database_Schema_Patch_001.sql` |
| Immutable operation records enforced | `04a_Operational_Database_Schema_Patch_001.sql` |
| Patch definitions separated from executions | `11_Files_vs_DB_Storage_Boundary.md`, `schemas/patch.yaml` |
| Template schema added | `schemas/template.yaml` |
| Patch schema added | `schemas/patch.yaml` |
| `secret-resolution` gate added | `06_Verification_Gate_Catalog.md`, `schemas/verification.yaml` |
| Verification path mismatches fixed | `schemas/verification.yaml` |
| `asset.yaml` expanded | `schemas/asset.yaml` |


---

# 01 Architecture Decision Records

Document ID: IRP-SCAF-V6-ADR  
Version: 1.0.0  
Status: Draft Baseline

---

## ADR Index

| ADR ID | Decision | Status |
|---|---|---|
| ADR-001 | Use a single factory kernel for all mutations | Accepted |
| ADR-002 | Use Git as initial factory asset storage | Accepted |
| ADR-003 | Use PostgreSQL for operational intelligence | Accepted |
| ADR-004 | Use S3-compatible object storage for generated artifacts and evidence | Accepted |
| ADR-005 | Implement as a modular monolith before distributed services | Accepted |
| ADR-006 | Freeze executable schemas before implementation | Accepted |
| ADR-007 | Use deterministic materializers only | Accepted |
| ADR-008 | Use overlay order base -> provider -> environment -> policy | Accepted |
| ADR-009 | Keep AI agents bounded behind kernel APIs | Accepted |
| ADR-010 | Separate factory implementation from runtime operations | Accepted |
| ADR-011 | Use bounded verification gates for MVP | Accepted |
| ADR-012 | Make operation records immutable | Accepted |

---

## ADR-001 - Single Factory Kernel

### Decision
All mutating actions shall pass through a single factory kernel.

### Rationale
The factory requires deterministic assembly, auditable operation history, rollback safety, verification gating, and AI containment. Allowing CLI, web, MCP, or agents to mutate assets or generated applications directly would fragment control.

### Consequences
- All operator surfaces call the same kernel API.
- The kernel owns operation records.
- Direct repository mutation is forbidden for governed actions.
- Kernel API design becomes a critical implementation artifact.

### Related Requirements
SCAF-KRN, SCAF-OPS, SCAF-AGT, IMPL-EXEC, IMPL-KERN.

---

## ADR-002 - Git as Initial Factory Asset Storage

### Decision
Factory assets shall initially be stored in Git repositories using deterministic filesystem layouts.

### Rationale
Git provides versioning, review, branching, diffing, and rollback semantics without requiring a custom asset registry on day one.

### Consequences
- Asset manifests must be filesystem-discoverable.
- Semantic versioning must be encoded in asset metadata.
- Promotion can later add signing and registry publication.

---

## ADR-003 - PostgreSQL for Operational Intelligence

### Decision
Execution runs, dependency edges, provider bindings, verification history, upgrade lineage, operation records, and artifact lineage shall initially be stored in PostgreSQL.

### Rationale
The system needs relational traceability, audit queries, dependency traversal, and lineage analysis. PostgreSQL is sufficient and avoids premature graph/database complexity.

### Consequences
- A graph database is deferred.
- Dependency traversal is implemented using edge tables.
- Operational analytics can be built from SQL views.

---

## ADR-004 - S3-Compatible Object Storage

### Decision
Generated artifacts, verification evidence, snapshots, logs, and large operation outputs shall be stored in S3-compatible object storage.

### Rationale
The operational DB should store metadata, not large blobs. Object storage supports durable evidence and generated artifact retention.

### Consequences
- Operation records reference object URIs.
- Evidence records reference object URIs.
- Retention and lifecycle policies are required.

---

## ADR-005 - Modular Monolith First

### Decision
The MVP shall be implemented as a modular monolith with clean internal boundaries.

### Rationale
The immediate risk is not runtime scale. The immediate risk is implementation drift. A modular monolith reduces operational complexity while proving the asset model, kernel sequencing, and generation pipeline.

### Consequences
- Distributed orchestration is deferred.
- Service boundaries are modeled internally first.
- Runtime Operations Platform capabilities are integrated later.

---

## ADR-006 - Executable Schemas Before Coding

### Decision
The starter schemas in this pack must be treated as frozen contracts before implementation begins.

### Rationale
Without schemas, teams will invent incompatible versions of assets, manifests, contracts, providers, materializers, verification profiles, and telemetry.

### Consequences
- Schema changes require ADR or version bump.
- Kernel validation must enforce schema compatibility.
- Sample assets must conform to these schemas.

---

## ADR-007 - Deterministic Materializers Only

### Decision
Materializers shall produce identical outputs for identical inputs.

### Rationale
Rollback, replay, verification, and auditability depend on deterministic generation. Non-deterministic materializers make debugging and compliance difficult.

### Consequences
- Materializers must declare inputs.
- Randomness, time, environment access, and external calls must be controlled.
- Materializer execution emits lineage hashes.

---

## ADR-008 - Overlay Precedence

### Decision
Overlay order shall be deterministic:

```text
base -> provider -> environment -> policy
```

### Rationale
Overlay ambiguity is a major source of implementation drift. This order keeps default behavior, provider choices, deployment environment, and policy overrides separate.

### Consequences
- Recursive overlay inheritance is forbidden for MVP.
- Runtime overlay mutation is forbidden.
- Effective configuration must be explainable.

---

## ADR-009 - Bounded AI Agents

### Decision
AI agents may propose, plan, and generate candidate changes, but must never bypass kernel validation, verification, approval, or operation recording.

### Rationale
The Innovation Lab architecture depends on controlled capability engineering, not freeform AI generation.

### Consequences
- Agent operations are kernel-mediated.
- Agent proposals create operation records.
- Human approval can be required for promotion or mutation.

---

## ADR-010 - Separate Factory from Runtime Operations

### Decision
The factory builds and governs generated applications. The Runtime Operations Platform operates them after deployment.

### Rationale
Mixing generation-time architecture with runtime operations creates scope explosion. The factory MVP must first prove asset composition.

### Consequences
- Deployment orchestration, SLOs, incident recovery, and tenant runtime operations are tracked but not MVP-critical.
- Runtime requirements remain traceable for later phases.

---

## ADR-011 - Bounded Verification for MVP

### Decision
MVP verification shall prioritize contract integrity, provider compatibility, dependency safety, deterministic generation, schema validation, and lineage completeness.

### Rationale
Full runtime simulation, chaos testing, multi-region failover, and advanced compliance testing are not required to prove the first implementation architecture.

### Consequences
- Verification gates are risk-prioritized.
- Optional gates can be added later.
- Blocking gates are explicitly identified.

---

## ADR-012 - Immutable Operation Records

### Decision
Operation records shall be append-only and immutable after completion.

### Rationale
Traceability, auditability, rollback, and replay depend on trustworthy operational records.

### Consequences
- Corrections are new records, not edits.
- Operation records link to input hashes, output hashes, evidence, actor, surface, and decision status.
- Promotion and rollback must reference prior operation IDs.


---

# 02 Kernel API Specification

Document ID: IRP-SCAF-V6-KAPI  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

The Kernel API is the only allowed mutation boundary for the factory.

All CLI, Web Control Plane, MCP, and AI agent operations shall call this API.

---

## 2. API Principles

| Principle | Meaning |
|---|---|
| Kernel-owned mutation | No operator surface directly mutates assets, generated apps, registries, or promoted catalogs |
| Plan before apply | Mutating commands first produce a plan |
| Verify before promote | Promotion requires verification evidence |
| Record everything | Every operation creates an immutable operation record |
| Deterministic execution | Same inputs must produce same outputs |
| Replay support | Execution inputs, versions, and hashes must be recorded |

---

## 3. Core Kernel Operations

| Operation | Method | Mutates State | Purpose |
|---|---:|---:|---|
| `CreateBlueprint` | POST | Yes | Create a blueprint from intent |
| `ValidateBlueprint` | POST | No | Validate blueprint schema and constraints |
| `ResolveManifests` | POST | No | Load asset manifests |
| `ResolveDependencies` | POST | No | Build deterministic dependency graph |
| `BindProviders` | POST | No | Resolve provider choices and compatibility |
| `ApplyOverlays` | POST | No | Compute effective configuration |
| `PlanComposition` | POST | No | Produce composition plan |
| `ExecuteMaterializers` | POST | Yes | Generate files/artifacts |
| `RunVerificationProfile` | POST | Yes | Execute verification gates |
| `PromoteAsset` | POST | Yes | Promote verified asset to catalog |
| `PromoteProduct` | POST | Yes | Promote generated product |
| `CreateSnapshot` | POST | Yes | Snapshot state before mutation |
| `RollbackOperation` | POST | Yes | Restore prior state |
| `InspectRunHistory` | GET | No | Query run history |
| `InspectLineage` | GET | No | Query asset/artifact lineage |

---

## 4. Canonical Lifecycle

```text
Load Blueprint
-> Validate Blueprint
-> Resolve Manifests
-> Resolve Dependencies
-> Bind Providers
-> Apply Overlays
-> Plan Composition
-> Create Snapshot
-> Execute Materializers
-> Run Verification
-> Record Operational Lineage
-> Promote or Rollback
```

---

## 5. Operation Envelope

Every kernel operation uses this envelope:

```json
{
  "requestId": "req-001",
  "actor": {
    "type": "human|agent|system",
    "id": "user-001"
  },
  "surface": "cli|web|mcp|system",
  "operation": "PlanComposition",
  "mode": "plan|apply|dry-run",
  "blueprintRef": "blueprints/app-a.yaml",
  "inputRefs": [],
  "metadata": {}
}
```

---

## 6. Response Envelope

```json
{
  "operationId": "op-20260526-000001",
  "status": "planned|succeeded|failed|blocked",
  "summary": "Composition plan generated",
  "artifacts": [],
  "evidence": [],
  "warnings": [],
  "errors": []
}
```

---

## 7. Error Model

| Code | Meaning |
|---|---|
| `SCHEMA_INVALID` | Input failed schema validation |
| `DEPENDENCY_CYCLE` | Dependency graph contains cycle |
| `PROVIDER_INCOMPATIBLE` | Selected provider cannot satisfy contract |
| `OVERLAY_CONFLICT` | Overlay precedence produced conflict |
| `MATERIALIZER_FAILED` | Materializer execution failed |
| `VERIFICATION_FAILED` | Blocking verification gate failed |
| `APPROVAL_REQUIRED` | Human approval is required |
| `SNAPSHOT_REQUIRED` | Mutation blocked because no snapshot exists |
| `ROLLBACK_FAILED` | Rollback did not complete safely |
| `POLICY_DENIED` | Policy evaluation denied execution |

---

## 8. OpenAPI-Style Contract

See `schemas/kernel-api.yaml`.


---

# 03 Asset, Manifest, and Contract Schemas

Document ID: IRP-SCAF-V6-SCHEMA  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

This document freezes the starter executable contracts used by the factory.

These schemas prevent implementation drift across:

- capability assets
- manifests
- contracts
- provider adapters
- materializers
- verification profiles
- telemetry contracts
- overlays
- blueprints

---

## 2. Standard Asset Filesystem

```text
factory-assets/
  auth-core/
    asset.yaml
    contracts/
      contract.yaml
    manifests/
      manifest.yaml
    providers/
      clerk.provider.yaml
      auth0.provider.yaml
    materializers/
      nextjs.materializer.yaml
      go.materializer.yaml
    overlays/
      base.yaml
      provider.clerk.yaml
      environment.production.yaml
      policy.default.yaml
    telemetry/
      telemetry.yaml
    verification/
      verification.yaml
    recipes/
      default.recipe.yaml
```

---

## 3. Required Starter Schemas

| File | Purpose |
|---|---|
| `asset.yaml` | Asset identity, version, lifecycle, boundaries |
| `manifest.yaml` | Dependencies, providers, overlays, composition metadata |
| `contract.yaml` | APIs, events, compatibility, provider expectations |
| `provider.yaml` | Provider implementation binding |
| `materializer.yaml` | Deterministic generation contract |
| `verification.yaml` | Gate definitions and blocking rules |
| `telemetry.yaml` | Event contract and required attributes |
| `blueprint.yaml` | Application composition intent |
| `overlay.yaml` | Overlay patch/config object |

---

## 4. Overlay Precedence

```text
base -> provider -> environment -> policy
```

Recursive overlays are forbidden in MVP.

---

## 5. Schema Change Rule

Any breaking schema change requires:

1. new schema version,
2. migration note,
3. compatibility statement,
4. update to traceability matrix,
5. ADR if it changes architecture behavior.


---

# 04 Operational Database Schema

Document ID: IRP-SCAF-V6-DB  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

The Operational DB stores metadata needed for:

- execution runs
- immutable operation records
- dependency edges
- provider bindings
- verification evidence
- upgrade lineage
- artifact lineage
- snapshots
- promotion history
- rollback history

PostgreSQL is the initial database.

---

## 2. Design Rules

| Rule | Meaning |
|---|---|
| DB stores metadata | Large artifacts and evidence files go to object storage |
| Operation records are append-only | Never update completed operation records |
| Lineage is queryable | Assets, providers, artifacts, and runs must connect |
| Verification evidence is durable | Evidence references object storage |
| Rollback references snapshots | Rollback is never anonymous |

---

## 3. Tables

See `04_Operational_Database_Schema.sql`.

---

## 4. Minimum Query Use Cases

| Use Case | Tables |
|---|---|
| Show run history | `operation_records`, `execution_runs` |
| Explain generated file | `artifact_lineage`, `operation_records` |
| Find impacted apps from asset upgrade | `dependency_edges`, `artifact_lineage` |
| Verify promotion eligibility | `verification_results`, `promotion_records` |
| Roll back failed generation | `snapshots`, `rollback_records`, `operation_records` |


---

# 05 Telemetry and Event Schema

Document ID: IRP-SCAF-V6-TEL  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

Telemetry must support:

- auditability
- operation replay
- verification evidence
- lineage traversal
- debugging
- runtime correlation
- agent governance

---

## 2. Required Event Fields

Every factory event shall include:

| Field | Required | Purpose |
|---|---:|---|
| `eventId` | Yes | Unique event identifier |
| `eventName` | Yes | Semantic event name |
| `eventVersion` | Yes | Event schema version |
| `timestamp` | Yes | Event time |
| `traceId` | Yes | Cross-system correlation |
| `runId` | Yes | Execution run |
| `operationId` | Yes | Kernel operation |
| `actor.type` | Yes | human, agent, system |
| `actor.id` | Yes | Actor identifier |
| `surface` | Yes | cli, web, mcp, system |
| `asset.id` | Conditional | Asset context |
| `asset.version` | Conditional | Asset version |
| `status` | Yes | started, completed, failed, blocked |

---

## 3. Canonical Factory Events

| Event | Category |
|---|---|
| `factory.operation.started` | operation |
| `factory.operation.completed` | operation |
| `blueprint.validated` | blueprint |
| `manifest.resolved` | composition |
| `dependency.graph.resolved` | composition |
| `provider.bound` | composition |
| `overlay.applied` | composition |
| `materializer.started` | generation |
| `materializer.completed` | generation |
| `verification.gate.completed` | verification |
| `promotion.completed` | governance |
| `rollback.completed` | recovery |

---

## 4. Operation Record Schema

See `schemas/operation-record.schema.json`.

---

## 5. Telemetry Contract

See `schemas/telemetry.yaml`.


---

# 06 Verification Gate Catalog

Document ID: IRP-SCAF-V6-VDD  
Version: 1.1.0  
Status: Implementation Baseline Candidate

---

# 1. Purpose

This catalog defines the first verification gates for implementation.

Verification must be bounded, deterministic, evidence-producing, and risk-oriented.

---

# 2. Gate Classes

| Gate ID | Priority | Blocking | Purpose |
|---|---|---:|---|
| `schema-validation` | CRITICAL | Yes | Validate asset, manifest, contract, provider, materializer, blueprint, template, patch, recipe, upgrade, telemetry, and verification schemas |
| `contract-integrity` | CRITICAL | Yes | Confirm APIs/events/provider expectations are complete |
| `provider-compatibility` | CRITICAL | Yes | Confirm selected provider implements required contract |
| `secret-resolution` | CRITICAL | Yes | Confirm required secrets/config keys are declared and resolvable without storing secret values in files |
| `dependency-safety` | HIGH | Yes | Detect cycles, invalid versions, missing assets |
| `overlay-determinism` | HIGH | Yes | Confirm overlay order and no recursion/conflicts |
| `deterministic-generation` | HIGH | Yes | Same inputs produce same output hash |
| `lineage-completeness` | HIGH | Yes | Confirm materializer emitted input/output lineage |
| `template-governance` | HIGH | Yes | Confirm templates declare owner, compatibility, inputs, and generated outputs |
| `patch-governance` | HIGH | Yes | Confirm patches are reversible, replayable, diff-visible, and lineage-tracked |
| `telemetry-contract` | MEDIUM | No | Confirm required events and attributes exist |
| `upgrade-safety` | HIGH | Yes | Confirm version upgrade and compatibility rules |
| `rollback-safety` | HIGH | Yes | Confirm snapshot and rollback records exist |
| `security-baseline` | HIGH | Yes | Check secrets, signed artifacts, tenant-sensitive controls |
| `runtime-smoke` | OPTIONAL | No | Optional runtime simulation |

---

# 3. Evidence Model

Each gate emits:

```json
{
  "gateId": "contract-integrity",
  "status": "passed",
  "blocking": true,
  "inputHash": "sha256:...",
  "outputHash": "sha256:...",
  "evidenceUri": "s3://...",
  "startedAt": "...",
  "completedAt": "..."
}
```

---

# 4. Waiver Rule

Blocking gates cannot be waived in MVP.

Non-blocking gates can produce warnings but must still emit evidence.

---

# 5. Starter Verification Profile

See `schemas/verification.yaml`.

---

# 6. Template and Patch Governance

Template governance and patch governance are now first-class verification concerns.

| Governance Area | Required Schema | Blocking Gate |
|---|---|---|
| Templates | `schemas/template.yaml` | `template-governance` |
| Patches | `schemas/patch.yaml` | `patch-governance` |

Patch/template governance is accepted as good, but only complete when these schemas are present and validated.


---

# 07 CLI Command Specification

Document ID: IRP-SCAF-V6-CLI  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

The CLI is the first operator surface.

The CLI shall call the Kernel API. It shall not mutate assets, generated apps, registries, or snapshots directly.

---

## 2. Command Principles

| Principle | Requirement |
|---|---|
| Plan/apply separation | Mutating actions must support `--plan` before `--apply` |
| JSON output | All commands support `--json` |
| Operation ID | Every command returns or references an operation ID |
| Kernel-only mutation | CLI never bypasses the kernel |
| Dry-run support | Composition and upgrade commands support dry-run |
| Evidence visibility | Verification commands show evidence references |

---

## 3. Commands

### 3.1 Asset Commands

```bash
scaf asset validate factory-assets/auth-core
scaf asset inspect auth-core --version 1.0.0
scaf asset promote auth-core --version 1.0.0 --verification ver-001
```

### 3.2 Blueprint Commands

```bash
scaf blueprint validate blueprints/app-a.yaml
scaf blueprint plan blueprints/app-a.yaml --json
```

### 3.3 Composition Commands

```bash
scaf compose plan blueprints/app-a.yaml
scaf compose apply blueprints/app-a.yaml --snapshot
scaf compose dry-run blueprints/app-a.yaml
```

### 3.4 Verification Commands

```bash
scaf verify run --profile auth-core-default --asset auth-core
scaf verify inspect ver-001 --json
```

### 3.5 Lineage Commands

```bash
scaf lineage inspect --artifact src/auth/index.ts
scaf lineage graph --run run-001
```

### 3.6 Upgrade Commands

```bash
scaf upgrade plan auth-core --from 1.0.0 --to 1.1.0
scaf upgrade apply auth-core --to 1.1.0 --snapshot
```

### 3.7 Rollback Commands

```bash
scaf rollback plan --operation op-001
scaf rollback apply --snapshot snap-001
```

---

## 4. Exit Codes

| Code | Meaning |
|---:|---|
| 0 | Success |
| 1 | General failure |
| 2 | Schema validation failure |
| 3 | Dependency resolution failure |
| 4 | Provider compatibility failure |
| 5 | Verification failure |
| 6 | Policy denial |
| 7 | Approval required |
| 8 | Snapshot/rollback failure |

---

## 5. Output Shape

```json
{
  "operationId": "op-001",
  "status": "succeeded",
  "summary": "Composition plan generated",
  "artifacts": [],
  "evidence": [],
  "warnings": [],
  "errors": []
}
```


---

# 08 MVP Implementation Roadmap

Document ID: IRP-SCAF-V6-ROADMAP  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. MVP Goal

Prove reusable capability composition using deterministic executable assets.

The MVP is validated when:

1. Three reusable assets exist.
2. Two generated applications share the same assets.
3. Provider swapping works.
4. Deterministic generation is proven.
5. Upgrade and rollback can be demonstrated.
6. Operation lineage is queryable.

---

## 2. MVP Capability Cut Line

### Build First

| Priority | Capability |
|---:|---|
| 1 | `tenant-core` |
| 2 | `auth-core` |
| 3 | `rbac-core` |
| 4 | `audit-core` |

### Build Next

| Priority | Capability |
|---:|---|
| 5 | `jobs-core` |
| 6 | `notifications-core` |
| 7 | `workflow-core` |
| 8 | `api-gateway-core` |

### Defer

| Capability | Reason |
|---|---|
| Multi-region runtime | Too early |
| Service mesh | Too much runtime complexity |
| Advanced AI orchestration | Requires stable kernel first |
| Full marketplace/plugin platform | Requires promoted asset model first |

---

## 3. Phases

### Phase 0 - Freeze Contracts

Deliverables:
- schemas accepted
- ADRs accepted
- kernel API accepted
- operation record accepted
- DB schema accepted

Exit Criteria:
- no implementation ambiguity on asset structure or kernel sequence

### Phase 1 - Kernel Skeleton

Deliverables:
- manifest loader
- schema validator
- operation recorder
- dependency resolver
- provider binder

Exit Criteria:
- can load `tenant-core` and `auth-core`
- can produce operation records

### Phase 2 - Deterministic Generation

Deliverables:
- overlay engine
- materializer executor
- generated artifact lineage
- two simple materializers

Exit Criteria:
- same input produces same output hash

### Phase 3 - Verification

Deliverables:
- verification gate runner
- evidence persistence
- blocking gate behavior
- provider compatibility gate

Exit Criteria:
- failed contract blocks generation
- failed provider compatibility blocks generation

### Phase 4 - Reusable App Generation

Deliverables:
- generated app A
- generated app B
- shared assets reused
- provider swap demo

Exit Criteria:
- two generated apps share same assets
- provider change from local-auth to clerk/auth0 changes only provider binding and generated outputs

### Phase 5 - Upgrade and Rollback

Deliverables:
- asset version bump
- upgrade plan
- snapshot before mutation
- rollback demo
- upgrade lineage query

Exit Criteria:
- upgrade succeeds without asset rewrite
- rollback restores prior generated state

---

## 4. Runtime Operations Integration

Runtime Operations capabilities are not ignored.

They are sequenced later:

| Runtime Area | MVP Status |
|---|---|
| Deployment orchestrator | Stub |
| Observability | Basic structured events |
| Secrets manager | Interface only |
| Policy engine | Minimal policy checks |
| Tenant operations | Generated app concern |
| Reliability/SLO | Deferred |

---

## 5. Implementation Warning

Do not build the full runtime city before the factory can generate one reliable building.


---

# 09 Traceability Matrix

Document ID: IRP-SCAF-V6-TRACE  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

This matrix connects:

```text
CONOPS Need -> SRD Requirement -> TSD/IRP Spec -> Implementation Artifact -> Verification Gate
```

---

## 2. Implementation Architecture Traceability

| Source Need | Requirement IDs | IRP Artifact | Verification |
|---|---|---|---|
| Standard asset filesystem | IMPL-FS-001..005, IMPL-ASSET-001..005 | `schemas/asset.yaml`, asset directory standard | `schema-validation` |
| Executable schemas | IMPL-SCH-001..005 | `schemas/*.yaml`, `operation-record.schema.json` | `schema-validation` |
| Blueprint composition intent | IMPL-BP-001..005 | `schemas/blueprint.yaml`, Kernel API | `blueprint.validated` |
| Deterministic dependency resolution | IMPL-DEP-001..005, IMPL-COMP-001 | Kernel API, DB dependency edges | `dependency-safety` |
| Provider-aware resolution | IMPL-DEP-002, IMPL-PROV-001..005 | `provider.yaml`, provider bindings table | `provider-compatibility` |
| Overlay governance | IMPL-OVR-001..005 | `overlay.yaml`, ADR-008 | `overlay-determinism` |
| Materializer execution | IMPL-MAT-001..006 | `materializer.yaml`, Kernel API | `deterministic-generation`, `lineage-completeness` |
| Execution sequencing | IMPL-EXEC-001..007, IMPL-KERN-001..005 | Kernel lifecycle, operation records | `lineage-completeness` |
| Upgrade semantics | IMPL-UPG-001..005 | Roadmap Phase 5, DB upgrade lineage | `upgrade-safety`, `rollback-safety` |
| Operational intelligence | IMPL-OPS-001..005 | PostgreSQL schema | `lineage-completeness` |

---

## 3. Runtime Operations Traceability

| Source Need | Requirement IDs | IRP Artifact | MVP Treatment |
|---|---|---|---|
| Deployment governance | ROP-DEP-001..005 | Roadmap runtime integration | Deferred except artifact provenance |
| Runtime observability | ROP-OBS-001..005 | Telemetry schema | Basic structured events |
| Tenant operations | ROP-TEN-001..005 | Roadmap generated app scope | Deferred to runtime phase |
| Data governance | ROP-DAT-001..005 | DB schema, telemetry retention | Partial |
| Event systems | ROP-EVT-001..005 | Event schema | Partial |
| Runtime security | ROP-SEC-001..005 | ADRs, policy placeholders | Partial |
| Policy engine | ROP-POL-001..005 | Kernel policy denial code | Minimal MVP |

---

## 4. V6 Factory Traceability

| V6 Area | IRP Artifact |
|---|---|
| Single kernel | ADR-001, Kernel API |
| Deterministic materializers | ADR-007, `materializer.yaml` |
| Asset packages | `asset.yaml`, `manifest.yaml`, `contract.yaml` |
| Provider abstraction | `provider.yaml`, provider bindings table |
| Verification-gated promotion | Verification catalog, promotion records |
| Operation history | operation record schema, DB tables |
| Rollback | snapshots and rollback records |
| AI containment | ADR-009, Kernel API actor/surface model |
| Innovation Lab | Roadmap phases and promotion lifecycle |
| Runtime Operations | Roadmap runtime integration |

---

## 5. Gap Closure

This pack closes the earlier review gaps by adding:

| Prior Gap | Closure |
|---|---|
| Missing ICD | Kernel API Spec |
| Missing manifest specification | Asset/Manifest/Contract schemas |
| Missing data definition | Operational DB schema |
| Missing verification design | Verification Gate Catalog |
| Missing operation record schema | `operation-record.schema.json` |
| Missing CLI contract | CLI Command Spec |
| Weak roadmap | MVP Roadmap |
| Weak traceability | This matrix |


---

# 10 First Sprint Backlog

Document ID: IRP-SCAF-V6-SPRINT-001  
Version: 1.0.0  
Status: Draft Baseline

---

## Sprint Goal

Freeze implementation contracts and build the first executable factory skeleton.

---

## Sprint Duration

Recommended: 2 weeks

---

## Epic 1 - Contract Freeze

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-001 | Review and approve ADRs | ADR-001..012 reviewed and accepted or revised |
| SPRINT1-002 | Freeze starter schemas | `asset.yaml`, `manifest.yaml`, `contract.yaml`, `provider.yaml`, `materializer.yaml`, `verification.yaml`, `telemetry.yaml`, `blueprint.yaml`, `overlay.yaml` accepted |
| SPRINT1-003 | Freeze operation record schema | `operation-record.schema.json` accepted |
| SPRINT1-004 | Freeze kernel API operations | Kernel API operation list accepted |

---

## Epic 2 - Repository Skeleton

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-005 | Create factory repository layout | `/factory-assets`, `/kernel`, `/schemas`, `/generated-apps`, `/ops-db` exist |
| SPRINT1-006 | Add sample `tenant-core` asset | Asset follows standard filesystem |
| SPRINT1-007 | Add sample `auth-core` asset | Asset follows standard filesystem and has at least one provider |
| SPRINT1-008 | Add sample blueprint | Blueprint composes tenant-core and auth-core |

---

## Epic 3 - Kernel Skeleton

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-009 | Implement schema validator | Validates starter YAML schemas |
| SPRINT1-010 | Implement manifest loader | Loads asset manifests from deterministic filesystem |
| SPRINT1-011 | Implement dependency resolver stub | Produces deterministic graph and detects cycles |
| SPRINT1-012 | Implement operation recorder | Writes immutable operation records to PostgreSQL or local JSON fallback |
| SPRINT1-013 | Implement CLI command skeleton | `scaf asset validate`, `scaf blueprint validate`, `scaf compose plan` work |

---

## Epic 4 - Operational DB Bootstrap

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-014 | Apply DB schema | Tables created successfully |
| SPRINT1-015 | Persist execution run | Kernel creates `execution_runs` record |
| SPRINT1-016 | Persist operation record | Kernel creates `operation_records` record |
| SPRINT1-017 | Persist dependency edges | Resolver writes graph edges |

---

## Epic 5 - Verification Bootstrap

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-018 | Implement schema-validation gate | Invalid schema blocks operation |
| SPRINT1-019 | Implement dependency-safety gate | Cycle blocks operation |
| SPRINT1-020 | Emit verification evidence record | Gate result stored or written to evidence file |

---

## Definition of Done

A story is done only when:

- it follows the frozen schema,
- it emits or updates an operation record,
- failures are visible,
- tests exist for expected success and failure cases,
- traceability link is updated.

---

## Sprint Exit Criteria

The sprint is successful when:

1. `tenant-core` and `auth-core` assets validate.
2. A blueprint validates.
3. Dependency graph resolves deterministically.
4. Operation records are created.
5. Invalid schema fails clearly.
6. Cycle detection works.
7. CLI can execute the first three commands.


---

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


---

# 12 Factory Assets Contract Freeze
## V6 Implementation Readiness Addendum

Document ID: IRP-SCAF-V6-ASSET-FREEZE  
Version: 1.1.0  
Status: Implementation Baseline Candidate  
Applies To: V6 Implementation Readiness Pack

---

# 1. Purpose

This document freezes the minimum factory asset model before production implementation begins.

The SaaS Capability Asset Factory shall manufacture governed reusable capability assets.

Generated applications are compositions of those assets.

The factory asset is therefore the primary engineering product.

---

# 2. Factory Asset Definition

A Factory Asset is the smallest governed reusable capability package inside the factory ecosystem.

Examples:

```text
tenant-core
auth-core
rbac-core
audit-core
jobs-core
notifications-core
workflow-engine
api-gateway-core
observability-core
ai-runtime-core
```

A factory asset is NOT merely a folder of templates.

A factory asset is a governed capability package containing contracts, manifests, provider adapters, materializers, verification profiles, telemetry contracts, upgrade policies, templates, patches, and composition recipes.

---

# 3. Asset Maturity Levels

The required asset anatomy depends on asset maturity.

| Asset Level | Required Minimum | Allowed Use |
|---|---|---|
| Experimental | `asset.yaml`, draft `contracts/contract.yaml`, draft `manifests/manifest.yaml` | Innovation Lab only |
| Candidate | Experimental minimum plus provider expectations and verification draft | Candidate verification |
| Verified | Candidate plus provider, materializer, telemetry, verification, lineage evidence | Controlled composition testing |
| Promoted | Verified plus promotion record, immutable version, upgrade policy, package/Git tag | Governed reuse by generated applications |

This removes ambiguity between:

```text
smallest valid asset
```

and:

```text
promoted production-ready asset
```

---

# 4. Required Promoted Asset Anatomy

Every promoted factory asset shall contain or explicitly mark as `notApplicable`:

```text
factory-assets/
  <asset-id>/
    asset.yaml
    contracts/
      contract.yaml
    manifests/
      manifest.yaml
    providers/
      <provider>.provider.yaml
    materializers/
      <runtime>.materializer.yaml
    overlays/
      base.yaml
      provider.<provider>.yaml
      environment.<environment>.yaml
      policy.<policy>.yaml
    telemetry/
      telemetry.yaml
    verification/
      verification.yaml
    recipes/
      default.recipe.yaml
    upgrade-policies/
      upgrade.yaml
    templates/
      template.yaml
      ...
    patches/
      patch.yaml
      ...
```

If an artifact family does not apply, `asset.yaml` shall declare it:

```yaml
optionalArtifacts:
  patches: notApplicable
  templates: required
  upgradePolicies: required
```

---

# 5. Asset Contract Responsibilities

| Asset Part | Responsibility |
|---|---|
| `asset.yaml` | Identity, version, lifecycle, ownership, boundaries, artifact index |
| `contracts/` | APIs, events, provider expectations, compatibility rules |
| `manifests/` | Dependencies, provider bindings, overlays, composition metadata |
| `providers/` | Provider implementations of contracts |
| `materializers/` | Deterministic generation contracts |
| `overlays/` | Base/provider/environment/policy configuration |
| `telemetry/` | Structured events, metrics, trace requirements |
| `verification/` | Gate definitions and evidence expectations |
| `recipes/` | Composition behavior and assembly instructions |
| `upgrade-policies/` | SemVer, migrations, rollback, deprecation |
| `templates/` | Governed runtime templates owned by the asset |
| `patches/` | Reversible upgrade-safe patch definitions |

---

# 6. Asset Lifecycle

```text
Idea
-> Experimental
-> Candidate
-> Verified
-> Promoted
-> Deprecated
```

## 6.1 Experimental

Used inside Innovation Lab.

Allowed:
- incomplete providers
- prototype materializers
- exploratory contracts

Not allowed:
- production composition
- catalog promotion
- silent reuse by generated apps

## 6.2 Candidate

Asset has a proposed contract and manifest.

Required:
- schema validation
- dependency declaration
- provider expectation declaration
- verification profile draft

## 6.3 Verified

Asset passed required gates.

Required:
- contract integrity
- provider compatibility
- dependency safety
- deterministic generation
- lineage completeness

## 6.4 Promoted

Asset is available for governed composition.

Required:
- immutable version
- promotion record
- verification evidence
- compatibility metadata
- package or Git tag

## 6.5 Deprecated

Asset remains traceable but should not be selected for new compositions.

Required:
- deprecation policy
- migration path
- replacement guidance

---

# 7. Minimum MVP Assets

The MVP shall start with these assets:

| Priority | Asset | MVP Purpose |
|---:|---|---|
| 1 | `tenant-core` | Tenant identity and isolation foundation |
| 2 | `auth-core` | Authentication provider abstraction |
| 3 | `rbac-core` | Roles, permissions, memberships |
| 4 | `audit-core` | Operation and security audit events |

Next assets:

| Priority | Asset | Purpose |
|---:|---|---|
| 5 | `jobs-core` | Background execution |
| 6 | `notifications-core` | Email/webhook/notification events |
| 7 | `workflow-core` | Approval and long-running orchestration |
| 8 | `api-gateway-core` | API key, rate limit, webhook gateway |

---

# 8. Contract Freeze Requirements

Before coding the factory kernel, the following must be frozen:

| Contract | Required? | Freeze Status |
|---|---:|---|
| `asset.yaml` schema | Yes | Accepted Candidate |
| `contract.yaml` schema | Yes | Accepted Candidate |
| `manifest.yaml` schema | Yes | Accepted Candidate |
| `provider.yaml` schema | Yes | Accepted Candidate |
| `materializer.yaml` schema | Yes | Accepted Candidate |
| `overlay.yaml` schema | Yes | Accepted Candidate |
| `verification.yaml` schema | Yes | Accepted Candidate |
| `telemetry.yaml` schema | Yes | Accepted Candidate |
| `upgrade.yaml` schema | Yes | Accepted Candidate |
| `recipe.yaml` schema | Yes | Accepted Candidate |
| `template.yaml` schema | Yes | Added in v1.1 |
| `patch.yaml` schema | Yes | Added in v1.1 |
| template ownership rules | Yes | Added in v1.1 |
| patch governance rules | Yes | Added in v1.1 |

---

# 9. Deterministic Materializer Rules

Materializers shall:

- consume declared inputs only
- generate deterministic outputs
- emit lineage metadata
- emit telemetry events
- preserve input/output hashes
- support replay-safe execution
- support rollback-safe generation

Materializers shall NOT:

- mutate runtime systems directly
- bypass overlays
- access undeclared secrets
- depend on wall-clock time without controlled seed
- depend on uncontrolled network calls
- create unmanaged environment forks

---

# 10. Overlay Governance Rules

Overlay order is frozen as:

```text
base -> provider -> environment -> policy
```

Rules:

| Rule | Requirement |
|---|---|
| OVR-001 | Recursive overlays are forbidden in MVP |
| OVR-002 | Runtime overlay mutation is forbidden |
| OVR-003 | Overlay conflicts fail closed |
| OVR-004 | Effective overlay output must be recorded |
| OVR-005 | Overlay hash must be included in operation lineage |

---

# 11. Template Governance

Templates are governed capability artifacts.

They shall not exist as unmanaged freeform artifacts.

## 11.1 Template Ownership

Every template shall declare:

- template ID,
- owning asset,
- version,
- supported providers,
- supported runtimes,
- supported environments,
- semantic version compatibility,
- generated output paths,
- required inputs.

## 11.2 Template Storage

Template definitions belong in Git/files.

Template usage records belong in DB.

Generated template outputs belong in generated repositories or object storage.

## 11.3 Template Schema

See:

```text
schemas/template.yaml
```

---

# 12. Patch Governance

Patches are governed, reversible change definitions.

Patch definitions belong in files.

Patch executions belong in the database.

Patch evidence/diffs belong in object storage.

## 12.1 Patch Requirements

Patches shall support:

- reversibility,
- deterministic replay,
- immutable history,
- diff visibility,
- upgrade compatibility,
- rollback compatibility,
- lineage tracking.

## 12.2 Patch Schema

See:

```text
schemas/patch.yaml
```

---

# 13. Verification Freeze

The MVP blocking gates are frozen as:

| Gate | Blocking | Purpose |
|---|---:|---|
| schema-validation | Yes | Validate asset structures |
| contract-integrity | Yes | Validate API/event/provider expectations |
| provider-compatibility | Yes | Validate provider implements contract |
| secret-resolution | Yes | Validate declared secrets/config keys are resolvable without exposing values |
| dependency-safety | Yes | Validate graph and versions |
| overlay-determinism | Yes | Validate overlay order and conflicts |
| deterministic-generation | Yes | Validate reproducible output |
| lineage-completeness | Yes | Validate operation/artifact lineage |
| upgrade-safety | Yes | Validate compatibility and migration |
| rollback-safety | Yes | Validate recovery path |

Non-blocking MVP gates:

| Gate | Blocking | Purpose |
|---|---:|---|
| telemetry-contract | No | Validate telemetry completeness |
| runtime-smoke | No | Optional generated app check |

---

# 14. Asset Promotion Requirements

An asset can be promoted only if:

1. asset schema is valid,
2. contract schema is valid,
3. manifest schema is valid,
4. provider compatibility is verified,
5. secret resolution is verified where secrets/config are declared,
6. materializer deterministic check passes,
7. dependency safety check passes,
8. verification evidence exists,
9. operation record exists,
10. promotion record is created,
11. asset version is immutable after promotion.

---

# 15. Rejection and Rollback

Experimental/candidate assets may be rejected.

Promoted assets shall not be deleted to hide history.

Instead:

- mark deprecated,
- publish replacement,
- preserve lineage,
- preserve verification evidence,
- preserve migration guidance.

Rollback of generated applications shall reference:

- previous operation ID,
- snapshot ID,
- asset versions,
- provider bindings,
- overlay hash,
- materializer output hash.

---

# 16. Review Questions Before Coding

| Question | Required Answer |
|---|---|
| What is the smallest valid asset? | Experimental: `asset.yaml` + draft `contract.yaml` + draft `manifest.yaml` |
| What is the smallest promoted asset? | Verified/promoted package with required or explicitly notApplicable artifact families |
| Can an asset be used without a provider? | Only if provider is not applicable or local/default provider exists |
| Can a materializer generate arbitrary code? | No. It generates governed artifacts from declared inputs |
| Can templates live outside assets? | No, not for governed MVP assets |
| Can DB records override file definitions? | No. DB stores derived operational intelligence |
| Can failed verification be waived? | Blocking gates cannot be waived in MVP |
| Can AI promote assets? | No. AI can propose; kernel + verification + approval controls promotion |
| Can promoted asset versions mutate? | No. New version required |

---

# 17. Final Asset Principle

```text
Factory assets are governed capability packages.
Materializers make them executable.
Templates make them repeatable.
Patches make them evolvable.
Verification makes them trustworthy.
Lineage makes them explainable.
Promotion makes them reusable.
```


---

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


---

# 14 Contract Consistency Fixes Applied
## V6 Implementation Readiness Pack v3

Document ID: IRP-SCAF-V6-FIXES-001  
Version: 1.0.0  
Status: Fixes Applied

---

# 1. Purpose

This document records the fixes applied after the Review and Freeze Assessment.

The previous review found that the architecture was correct but several contract consistency issues needed to be fixed before freeze.

---

# 2. Fix Summary

| Issue | Status | Updated Artifact |
|---|---|---|
| Clarify Asset Catalog | Fixed | `11_Files_vs_DB_Storage_Boundary.md` |
| Add source references to DB-derived records | Fixed | `11_Files_vs_DB_Storage_Boundary.md`, `04a_Operational_Database_Schema_Patch_001.sql` |
| Enforce immutable operation records | Fixed | `04a_Operational_Database_Schema_Patch_001.sql` |
| Separate patch definitions from executions | Fixed | `11_Files_vs_DB_Storage_Boundary.md`, `12_Factory_Assets_Contract_Freeze.md`, `schemas/patch.yaml` |
| Add `template.yaml` | Fixed | `schemas/template.yaml` |
| Add `patch.yaml` | Fixed | `schemas/patch.yaml` |
| Add `secret-resolution` verification gate | Fixed | `06_Verification_Gate_Catalog.md`, `schemas/verification.yaml` |
| Fix verification path mismatches | Fixed | `schemas/verification.yaml` |
| Expand `asset.yaml` artifact references | Fixed | `schemas/asset.yaml` |
| Add patch/template governance schemas | Fixed | `schemas/template.yaml`, `schemas/patch.yaml`, `06_Verification_Gate_Catalog.md` |

---

# 3. Updated Freeze Status

| Area | Freeze Status |
|---|---|
| Files vs DB boundary | Accepted Candidate |
| Factory asset anatomy | Accepted Candidate |
| Asset Catalog model | Accepted Candidate |
| Source-reference rule | Accepted Candidate |
| Operation record immutability | Accepted Candidate |
| Patch governance | Accepted Candidate |
| Template governance | Accepted Candidate |
| Verification gate catalog | Accepted Candidate |
| Starter schemas | Accepted Candidate |
| SQL patch | Accepted Candidate |

---

# 4. Remaining Non-Blocking Work

The following are still recommended, but not required before starting Sprint 1:

1. Complete OpenAPI request/response schemas for every Kernel API operation.
2. Add example full `factory-assets/auth-core/` package.
3. Add contract test fixtures.
4. Add approval record schema.
5. Add policy decision record schema.
6. Add a generated-app sample repository.

---

# 5. Implementation Decision

The pack can now be treated as:

```text
Implementation Baseline Candidate v3
```

Recommended next step:

```text
Review v3 once.
Then mark accepted items as Implementation Baseline v1.
Then start Sprint 1.
```
