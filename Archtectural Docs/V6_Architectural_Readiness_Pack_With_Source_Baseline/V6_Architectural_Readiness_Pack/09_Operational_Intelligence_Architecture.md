# 09 Operational Intelligence Architecture

Document ID: ARP-SCAF-V6-OI  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Purpose

Operational Intelligence makes factory execution explainable, queryable, auditable, and recoverable.

## Operational Intelligence Domains

| Domain | Purpose |
|---|---|
| Execution Runs | Tracks factory executions |
| Operation Records | Immutable command history |
| Dependency Graph | Asset relationships and impact analysis |
| Provider Bindings | Provider selection and compatibility |
| Verification History | Gate outcomes and evidence |
| Artifact Lineage | Generated output provenance |
| Promotion History | Governance trail |
| Rollback History | Recovery trail |
| Telemetry Events | Operational observability |
| Patch Execution | Patch application lineage |
| Template Usage | Template-to-output lineage |

## Query Use Cases

| Query | Why It Matters |
|---|---|
| Which apps use `auth-core`? | Upgrade impact analysis |
| Which provider versions failed verification? | Provider risk analysis |
| Which operation generated this file? | Debugging and audit |
| Which templates generated rolled-back files? | Template quality governance |
| Which patch touched this artifact? | Patch governance |
| Which assets are safe to promote? | Catalog governance |
| Which rollback restored this app? | Recovery audit |

## Architecture Rule

```text
Operational intelligence is derived from governed execution.
It shall never override canonical asset definitions.
```
