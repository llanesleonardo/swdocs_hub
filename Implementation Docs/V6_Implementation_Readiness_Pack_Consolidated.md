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
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

This catalog defines the first verification gates for implementation.

Verification must be bounded, deterministic, evidence-producing, and risk-oriented.

---

## 2. Gate Classes

| Gate ID | Priority | Blocking | Purpose |
|---|---|---:|---|
| `schema-validation` | CRITICAL | Yes | Validate asset, manifest, contract, provider, materializer, blueprint schemas |
| `contract-integrity` | CRITICAL | Yes | Confirm APIs/events/provider expectations are complete |
| `provider-compatibility` | CRITICAL | Yes | Confirm selected provider implements required contract |
| `dependency-safety` | HIGH | Yes | Detect cycles, invalid versions, missing assets |
| `overlay-determinism` | HIGH | Yes | Confirm overlay order and no recursion/conflicts |
| `deterministic-generation` | HIGH | Yes | Same inputs produce same output hash |
| `lineage-completeness` | HIGH | Yes | Confirm materializer emitted input/output lineage |
| `telemetry-contract` | MEDIUM | No | Confirm required events and attributes exist |
| `upgrade-safety` | HIGH | Yes | Confirm version upgrade and compatibility rules |
| `rollback-safety` | HIGH | Yes | Confirm snapshot and rollback records exist |
| `security-baseline` | HIGH | Yes | Check secrets, signed artifacts, tenant-sensitive controls |
| `runtime-smoke` | OPTIONAL | No | Optional runtime simulation |

---

## 3. Evidence Model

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

## 4. Waiver Rule

Blocking gates cannot be waived in MVP.

Non-blocking gates can produce warnings but must still emit evidence.

---

## 5. Starter Verification Profile

See `schemas/verification.yaml`.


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
