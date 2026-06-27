# 04 Architecture Decision Record Index

Document ID: ARP-SCAF-V6-ADR-INDEX  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## ADR Index

| ADR ID | Decision | Status |
|---|---|---|
| A-ADR-001 | Use a single governed factory kernel | Accepted Candidate |
| A-ADR-002 | Treat factory assets as primary engineering products | Accepted Candidate |
| A-ADR-003 | Keep declarative assets in Git/files | Accepted Candidate |
| A-ADR-004 | Use PostgreSQL for operational intelligence | Accepted Candidate |
| A-ADR-005 | Use object storage for large immutable artifacts | Accepted Candidate |
| A-ADR-006 | Use package registry only for promoted distribution | Accepted Candidate |
| A-ADR-007 | Keep Asset Catalog as logical governed view | Accepted Candidate |
| A-ADR-008 | Use deterministic materializers only | Accepted Candidate |
| A-ADR-009 | Use bounded verification gates | Accepted Candidate |
| A-ADR-010 | Keep AI agents kernel-bounded | Accepted Candidate |
| A-ADR-011 | Separate factory from runtime operations | Accepted Candidate |
| A-ADR-012 | Start as modular monolith | Accepted Candidate |
| A-ADR-013 | Defer graph database until Postgres is insufficient | Accepted Candidate |
| A-ADR-014 | Defer service mesh and multi-region runtime operations | Accepted Candidate |

## Architecture-Level ADR Summaries

### A-ADR-001 — Single Governed Factory Kernel

Use a single kernel as the authority for governed mutation. This prevents drift across CLI, web, MCP, and AI surfaces.

### A-ADR-002 — Factory Assets as Primary Engineering Products

The factory manufactures reusable assets, not one-off applications.

### A-ADR-003 — Declarative Assets in Git/Files

Contracts, manifests, blueprints, recipes, providers, materializers, templates, patches, telemetry, verification, and upgrade policies remain file-based.

### A-ADR-004 — PostgreSQL for Operational Intelligence

Use PostgreSQL for runs, lineage, dependency graph, verification history, promotion history, rollback history, and telemetry metadata.

### A-ADR-007 — Asset Catalog as Logical View

The Asset Catalog is not a separate source of truth. It is a logical governed view across Git, package registry, DB metadata, verification evidence, and promotion records.

### A-ADR-012 — Modular Monolith First

Initial implementation is a modular monolith because the first risk is contract drift, not runtime scale.
