
# Technical Specification Document (TSD)
# V5 Hybrid Asset + Operational Intelligence Architecture

Document ID: TSD-SCAF-005
Version: 5.0.0
Status: Draft

---

# 1. Purpose

This TSD defines the implementation architecture for:
- hybrid asset storage
- operational intelligence indexing
- dependency graph management
- lineage tracking
- innovation lab isolation
- artifact persistence

---

# 2. Hybrid Storage Topology

```mermaid
flowchart TB

    subgraph Git_Repositories
        CONTRACTS["Contracts"]
        MANIFESTS["Manifests"]
        RECIPES["Recipes"]
        MATERIALIZERS["Materializers"]
        BLUEPRINTS["Blueprints"]
        VERIFY["Verification Profiles"]
    end

    subgraph Package_Registry
        PKG["Versioned Packages"]
    end

    subgraph Operational_Postgres
        RUNS["Execution Runs"]
        LINEAGE["Lineage"]
        DEPS["Dependency Graph"]
        VERIFY_DB["Verification History"]
        PROMO["Promotion History"]
        METRICS["Metrics"]
    end

    subgraph Object_Storage
        ARTIFACTS["Artifacts"]
        LOGS["Logs"]
        REPORTS["Verification Reports"]
    end

    KERNEL["Factory Kernel"]

    KERNEL --> Git_Repositories
    KERNEL --> Package_Registry
    KERNEL --> Operational_Postgres
    KERNEL --> Object_Storage
```

---

# 3. File-Based Asset Structure

Example asset structure:

```text
factory-assets/
  auth-core/
    contracts/
    manifests/
    providers/
    materializers/
    verification/
    telemetry/
    recipes/
```

All asset definitions shall remain declarative and version-controlled.

---

# 4. Operational Database Architecture

Operational databases shall store:

| Table |
|---|
| assets |
| asset_versions |
| composition_runs |
| verification_runs |
| upgrade_runs |
| rollback_runs |
| provider_bindings |
| dependency_edges |
| telemetry_events |
| promotion_history |
| execution_logs |

Operational databases shall NOT store canonical asset definitions.

---

# 5. Dependency Intelligence Architecture

Dependency intelligence shall support:
- recursive dependency traversal
- impact analysis
- compatibility analysis
- provider lineage
- upgrade analysis

Initial implementation shall use PostgreSQL recursive graph queries.

---

# 6. Artifact Storage Architecture

Object storage shall support:
- generated application artifacts
- verification reports
- telemetry exports
- logs
- snapshots
- rollback archives

Artifacts shall remain immutable after promotion.

---

# 7. Innovation Lab Architecture

```mermaid
flowchart LR

    EXP["Experimental"]
    PROTO["Prototype"]
    VERIFY["Verification"]
    CAND["Candidate"]
    PROMOTE["Promoted"]

    EXP --> PROTO
    PROTO --> VERIFY
    VERIFY --> CAND
    CAND --> PROMOTE
```

The Innovation Lab shall remain isolated from promoted production assets until verification completes.

---

# 8. Database Governance

Operational databases shall:
- support indexed querying
- support lineage traversal
- support telemetry analytics
- support execution history
- support operational observability

Operational databases shall avoid becoming the canonical asset system.

---

# 9. Recommended Technology Stack

| Layer | Technology |
|---|---|
| Asset Definitions | Git/files |
| Package Storage | Package Registry |
| Operational Metadata | PostgreSQL |
| Telemetry | PostgreSQL + Object Storage |
| Search | PostgreSQL FTS |
| Artifacts | Object Storage |
| Dependency Graphs | PostgreSQL Recursive Queries |

---

# 10. Technical Principle

```text
The Factory Asset Architecture shall separate deterministic
engineering assets from operational execution intelligence
while preserving lineage, observability, and composability.
```
