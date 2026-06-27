
# CONOPS — SaaS Capability Asset Factory
## V5 Hybrid Asset + Operational Intelligence Architecture

Document ID: CONOPS-SCAF-005
Version: 5.0.0
Status: Draft

---

# 1. Purpose

This V5 update formalizes the hybrid architecture model for the SaaS Capability Asset Factory.

The architecture separates:
- declarative engineering assets
- operational runtime intelligence

The platform shall remain asset-driven while leveraging operational databases for lineage, telemetry, verification history, analytics, and dependency intelligence.

---

# 2. Core Architectural Principle

```text
Files are the source of truth for governed capability assets.

Databases store operational intelligence derived from factory execution.
```

The database shall support the factory.

The database shall NOT become the factory.

---

# 3. Hybrid Architecture Model

```mermaid
flowchart TB

    subgraph Git_Assets
        CONTRACTS["Contracts"]
        MANIFESTS["Manifests"]
        RECIPES["Recipes"]
        PROVIDERS["Providers"]
        MATERIALIZERS["Materializers"]
        BLUEPRINTS["Blueprints"]
        VERIFY["Verification Profiles"]
        TELE["Telemetry Schemas"]
    end

    subgraph Operational_DB
        RUNS["Execution Runs"]
        LINEAGE["Lineage"]
        VERIFY_DB["Verification History"]
        METRICS["Metrics"]
        TELE_DB["Telemetry"]
        PROMO["Promotion History"]
        DEPS["Dependency Graphs"]
    end

    KERNEL["Factory Kernel"]

    KERNEL --> Git_Assets
    KERNEL --> Operational_DB
```

---

# 4. Asset Philosophy

Factory assets are:
- versioned
- diffable
- reviewable
- portable
- reproducible
- promotable

Factory assets therefore belong in:
- Git repositories
- package registries
- artifact stores

---

# 5. Operational Intelligence Philosophy

Operational records are:
- dynamic
- query-oriented
- graph-oriented
- lineage-oriented
- telemetry-heavy

Operational intelligence therefore belongs in:
- PostgreSQL
- telemetry stores
- object storage
- indexed metadata systems

---

# 6. Declarative Asset Categories

The following shall remain file-based assets:

| Asset Type |
|---|
| contracts |
| manifests |
| recipes |
| blueprints |
| provider definitions |
| materializers |
| verification profiles |
| telemetry schemas |
| prompts |
| policy definitions |
| templates |
| upgrade policies |

---

# 7. Operational Database Categories

The following shall remain database-managed operational records:

| Operational Record |
|---|
| scaffold runs |
| verification runs |
| upgrade executions |
| rollback history |
| telemetry events |
| dependency lineage |
| promotion history |
| execution logs |
| provider compatibility results |
| analytics |

---

# 8. Innovation Lab Integration

The Innovation Lab shall support:
- experimental capability assets
- prototype packages
- isolated verification
- controlled promotion
- capability graduation

Experimental assets may exist independently before promotion into the governed asset catalog.

---

# 9. Strategic Principle

```text
The factory shall remain asset-driven while operational
intelligence systems provide observability, lineage,
queryability, and execution insight.
```
