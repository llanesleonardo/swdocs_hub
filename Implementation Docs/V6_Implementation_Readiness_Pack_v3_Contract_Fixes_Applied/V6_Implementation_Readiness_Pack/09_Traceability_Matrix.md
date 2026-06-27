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
