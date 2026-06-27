# 01 Architecture Executive Summary

Document ID: ARP-SCAF-V6-SUMMARY  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## System Identity

The SaaS Capability Asset Factory is a governed software manufacturing system.

It does not primarily handcraft applications. It manufactures reusable, governed capability assets that can be composed by a factory kernel into generated SaaS products.

## Core Architectural Thesis

```text
Applications are assembled from reusable governed factory assets.

Factory assets remain declarative and version-controlled.

The factory kernel executes deterministic composition.

Operational intelligence records what happened.

Runtime operations safely run generated products after deployment.
```

## Architecture in One Sentence

The system is a **kernel-governed, asset-driven, verification-first SaaS factory** that separates declarative engineering assets from operational intelligence while preserving lineage, reproducibility, rollback safety, and promotion governance.

## Major Architecture Decisions

| Decision | Summary |
|---|---|
| Single factory kernel | All mutating operations pass through one governed kernel |
| Asset-driven factory | Reusable factory assets are primary engineering products |
| Git/file source of truth | Declarative assets live in version-controlled files |
| Operational Postgres | Execution history, lineage, dependency graphs, and verification history live in DB |
| Object storage | Large evidence, snapshots, generated artifacts, and reports live in object storage |
| Package registry | Promoted reusable assets are distributed as versioned packages |
| Modular monolith first | Avoid distributed platform complexity until asset composition is proven |
| Deterministic materializers | Generation must be reproducible and replayable |
| Bounded verification | Verification is risk-proportional and blocking only where necessary |
| Runtime separation | Factory builds products; Runtime Operations Platform operates them |

## Architecture Layers

```text
Operator Surfaces
  CLI / Web / MCP / Agents

Factory Kernel
  Blueprint validation / Dependency resolution / Provider binding / Overlays
  Materializer execution / Verification / Promotion / Rollback / Operation recording

Factory Assets
  Contracts / Manifests / Providers / Materializers / Templates / Patches
  Verification / Telemetry / Recipes / Upgrade policies

Operational Intelligence
  Runs / Operation records / Lineage / Dependency graph / Verification history
  Promotion history / Rollback records / Telemetry

Artifact Storage
  Generated artifacts / Evidence / Snapshots / Reports / Logs

Runtime Operations Platform
  Deployment / Observability / Reliability / Tenant ops / Policy / Secrets
```

## Final Architectural Position

```text
The system should be implemented as a modular monolith first,
with strict internal boundaries and executable contracts.

Distribution and advanced runtime automation should come later,
after reusable asset composition is proven.
```
