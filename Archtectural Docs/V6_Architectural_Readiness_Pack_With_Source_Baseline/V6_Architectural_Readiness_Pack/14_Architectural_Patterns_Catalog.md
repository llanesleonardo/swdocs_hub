# 14 Architectural Patterns Catalog

Document ID: ARP-SCAF-V6-PATTERNS  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Purpose

This catalog explains the architecture patterns intentionally used in the system.

Patterns are selected to solve engineering problems extracted from requirements, constraints, risks, and operational realities.

## Pattern Catalog

| Problem | Pattern | Why Used |
|---|---|---|
| Multiple operator surfaces | API Gateway / Facade | CLI, Web, MCP, AI call same kernel |
| Governed mutation | Command Pattern | Operations become auditable commands |
| Asset portability | Package-Centric Architecture | Assets become reusable capability packages |
| Provider swapping | Adapter Pattern | Providers implement stable contracts |
| Deterministic generation | Pipeline Pattern | Resolve -> bind -> overlay -> materialize -> verify |
| Runtime isolation | Ports and Adapters | Core factory logic separated from Git/DB/storage |
| Rollback | Snapshot / Memento | Restore from known-good state |
| Auditability | Append-only Operation Log | Immutable records |
| Dependency traversal | Graph/Edge Model | Impact and lineage analysis |
| Verification gating | Policy/Gate Pattern | Promotion requires evidence |
| AI containment | Human-in-the-loop / Guarded Agent | Agents propose, kernel controls |
| Runtime operations | Control Plane Pattern | Deployment/config/secrets/policy separated |
| Event/telemetry | Structured Event Pattern | Traceability and observability |
| Incremental modernization | Modular Monolith | Avoid premature distributed complexity |

## Explicitly Rejected Patterns for MVP

| Pattern | Reason Deferred |
|---|---|
| Microservices | Premature operational complexity |
| Full event sourcing | Too heavy for MVP |
| Neo4j graph DB | Postgres recursive queries are enough initially |
| Service mesh | Runtime complexity before runtime scale |
| Autonomous AI agents | Unsafe before kernel governance is proven |
| Full CQRS | Read/write separation not yet justified |
| Multi-region active-active | Runtime operations maturity not there yet |

## Pattern Selection Rule

```text
Do not introduce a pattern unless a requirement, risk, constraint,
or operational failure mode justifies it.
```
