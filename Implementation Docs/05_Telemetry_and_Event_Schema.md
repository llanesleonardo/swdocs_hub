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
