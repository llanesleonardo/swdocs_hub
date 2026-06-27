# 03 Architecture Principles

Document ID: ARP-SCAF-V6-PRINCIPLES  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Principle Summary

| ID | Principle |
|---|---|
| AP-001 | The factory shall be asset-driven |
| AP-002 | The kernel shall own all governed mutation |
| AP-003 | Declarative assets shall remain file-based |
| AP-004 | Operational intelligence shall be database-backed |
| AP-005 | Materializers shall be deterministic |
| AP-006 | Verification shall be risk-proportional |
| AP-007 | Runtime operations shall remain separated from factory generation |
| AP-008 | AI agents shall be bounded by contracts and kernel APIs |
| AP-009 | Promotion shall require evidence |
| AP-010 | Rollback shall require lineage and snapshots |
| AP-011 | Architecture shall favor modular monolith first |
| AP-012 | Implementation contracts shall be frozen before coding |

## Key Principles

### AP-001 — Asset-Driven Factory

The primary product of the factory is the reusable capability asset. Applications are compositions of governed assets.

### AP-002 — Kernel-Owned Mutation

All mutations pass through the factory kernel.

Forbidden:

- direct DB mutation by agents
- direct Git mutation by generated workflows
- direct promotion without verification
- direct runtime mutation by materializers

### AP-003 — File-Based Declarative Assets

Files are used for contracts, manifests, blueprints, providers, materializers, templates, patches, telemetry, verification, recipes, and upgrade policies.

### AP-004 — DB-Backed Operational Intelligence

The database stores execution runs, operation records, dependency graphs, verification history, provider bindings, promotion history, rollback history, and telemetry metadata.

The database must not become the factory.

### AP-005 — Deterministic Materializers

Materializers are governed generation engines. Same inputs must produce same outputs.

### AP-006 — Risk-Proportional Verification

Verification must prevent serious failures without becoming larger than the factory.

### AP-011 — Modular Monolith First

The MVP should avoid premature microservices. Internal boundaries should be clear, but deployment should remain simple.
