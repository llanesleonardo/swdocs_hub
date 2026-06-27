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
