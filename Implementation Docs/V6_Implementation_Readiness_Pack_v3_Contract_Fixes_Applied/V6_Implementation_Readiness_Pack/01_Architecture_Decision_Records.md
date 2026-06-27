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
