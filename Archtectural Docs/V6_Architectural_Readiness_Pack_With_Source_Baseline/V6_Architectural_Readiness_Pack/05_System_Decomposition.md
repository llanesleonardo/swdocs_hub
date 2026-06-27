# 05 System Decomposition

Document ID: ARP-SCAF-V6-DECOMP  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Top-Level Decomposition

```mermaid
flowchart TB

    OPS["Operator Surfaces"]
    KERNEL["Factory Kernel"]
    ASSETS["Factory Assets"]
    OI["Operational Intelligence"]
    STORAGE["Artifact/Object Storage"]
    PKG["Package Registry"]
    RUNTIME["Runtime Operations Platform"]
    APPS["Generated Applications"]

    OPS --> KERNEL
    KERNEL --> ASSETS
    KERNEL --> OI
    KERNEL --> STORAGE
    KERNEL --> PKG
    KERNEL --> APPS
    APPS --> RUNTIME
```

## Subsystems

| Subsystem | Responsibility |
|---|---|
| Operator Surfaces | CLI, Web, MCP, AI entry points |
| Factory Kernel | Governed execution authority |
| Blueprint Engine | Validates application intent |
| Manifest Resolver | Loads asset manifests |
| Dependency Resolver | Resolves dependency graph |
| Provider Binder | Binds providers to contracts |
| Overlay Engine | Computes effective configuration |
| Materializer Executor | Generates deterministic artifacts |
| Verification Engine | Runs gates and evidence production |
| Promotion Engine | Promotes verified assets/products |
| Snapshot/Rollback Engine | Creates recovery points and restores |
| Operation Recorder | Writes immutable operation records |
| Asset Catalog View | Logical governed asset view |
| Operational Intelligence | Runs, lineage, graphs, verification history |
| Object Storage | Evidence, snapshots, artifacts, reports |
| Runtime Operations | Deploy, observe, recover generated apps |

## MVP Decomposition

For MVP, implement:

```text
CLI
Kernel API
Schema Validator
Manifest Loader
Dependency Resolver
Provider Binder
Overlay Engine
Materializer Executor
Verification Gate Runner
Operation Recorder
PostgreSQL Operational DB
Local/Object Artifact Store
```

Defer:

```text
Web Control Plane
Full MCP agent workflow
Package registry automation
Runtime deployment orchestration
Advanced policy engine
Service mesh
Multi-region operations
```
