# 06 Factory Kernel Architecture

Document ID: ARP-SCAF-V6-KERNEL  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Kernel Role

The factory kernel is the governed execution authority.

All mutating actions must pass through the kernel.

## Kernel Execution Lifecycle

```mermaid
flowchart LR

    BP["Load Blueprint"]
    VB["Validate Blueprint"]
    MAN["Resolve Manifests"]
    DEP["Resolve Dependencies"]
    PROV["Bind Providers"]
    OVR["Apply Overlays"]
    PLAN["Plan Composition"]
    SNAP["Create Snapshot"]
    MAT["Execute Materializers"]
    VER["Run Verification"]
    REC["Record Lineage"]
    PROM["Promote / Rollback"]

    BP --> VB --> MAN --> DEP --> PROV --> OVR --> PLAN --> SNAP --> MAT --> VER --> REC --> PROM
```

## Kernel Responsibilities

| Responsibility | Description |
|---|---|
| Validate inputs | Ensure blueprints/assets conform to schemas |
| Resolve assets | Locate manifests/contracts/providers/materializers |
| Build dependency graph | Produce deterministic graph |
| Bind providers | Ensure provider compatibility |
| Apply overlays | Compute effective config |
| Execute materializers | Generate artifacts deterministically |
| Run verification | Execute blocking/non-blocking gates |
| Record operations | Persist immutable operation records |
| Create snapshots | Preserve recovery points |
| Promote | Promote verified assets/products |
| Rollback | Restore previous known-good state |

## Kernel Non-Responsibilities

The kernel shall NOT:

- directly operate production runtime infrastructure
- become a general workflow engine
- replace Git
- replace package registry
- store canonical asset definitions in DB
- allow AI bypass
- perform uncontrolled code generation

## Kernel Pattern Mapping

| Problem | Pattern |
|---|---|
| Multiple operator surfaces | API Gateway / Facade |
| Governed mutation | Command pattern |
| Deterministic generation | Pipeline |
| Work sequencing | Orchestrator |
| Asset abstraction | Ports and Adapters |
| Verification gating | Policy / Gate pattern |
| Rollback | Snapshot / Memento |
| Operational history | Audit log |
