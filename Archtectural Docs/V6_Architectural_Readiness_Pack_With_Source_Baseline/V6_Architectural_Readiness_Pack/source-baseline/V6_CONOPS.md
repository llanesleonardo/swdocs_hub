# CONOPS — Unified SaaS Capability Asset Factory V6

**Document ID:** CONOPS-SCAF-006  
**Version:** 6.0.0  
**Status:** Draft Baseline Candidate  
**Scope:** Unified CLI-first SaaS Factory + SaaS Capability Asset Factory + Factory Asset Governance + Hybrid Operational Intelligence

---

# 1. Purpose

This Concept of Operations defines how the V6 SaaS Capability Asset Factory operates as a governed software manufacturing ecosystem.

The V6 architecture merges all previous document lines into one coherent operating model:

- CLI-first SaaS Factory operating model
- component-centric SaaS Capability Factory
- factory asset manufacturing model
- deterministic materializer governance
- hybrid file-based assets plus operational intelligence
- Innovation Lab governance
- missing SaaS platform component backlog
- alignment and technical review findings

The factory is not merely a code generator. It is a **governed product-line operating system** for manufacturing reusable capability assets and assembling verified products from those assets.

---

# 2. Source Documents Incorporated

| Document | File | V6 Use |
| --- | --- | --- |
| CONOPS-SF-001 | saas_factory_conops_vmodel.html | CLI-first V-Model CONOPS: single kernel, operator surfaces, Innovation Lab, AI governance, domain profiles, verification, snapshot rollback. |
| SRD-SF-001 | saas_factory_srd.html | Original CLI-first SaaS Factory SRD with 142 system requirements. |
| TSD-SF-001 | SaaS_Factory_TSD.html | Original CLI-first SaaS Factory TSD with kernel, blueprint, composition, scaffold, verification, lab, domain, AI, telemetry, upgrade, security, CLI. |
| CONOPS-SCAF-002 | UPDATED_SaaS_Capability_Factory_CONOPS.html | Component-centric product-line operating system CONOPS. |
| SRD-SCAF-002 | UPDATED_SaaS_Capability_Factory_SRD.html | Reusable SaaS capability asset SRD: package-centric capabilities, API, events, workflow, AI, observability. |
| TSD-SCAF-002 | UPDATED_SaaS_Capability_Factory_TSD.html | SaaS capability asset factory TSD: package engine, capability assets, API/event/workflow/observability/AI platforms. |
| CONOPS-SCAF-003 | V3_Factory_Asset_CONOPS.md | Factory asset manufacturing model: assets as governed capability packages. |
| SRD-SCAF-003 | V3_Factory_Asset_SRD.md | Factory asset architecture requirements: assets, contracts, manifests, providers, materializers, verification, telemetry, upgrade, composition, catalog. |
| TSD-SCAF-003 | V3_Factory_Asset_TSD.md | Factory asset architecture implementation topology. |
| CONOPS-SCAF-004 | V4_Factory_Asset_CONOPS.md | Operational governance addendum: materializer governance, overlays, templates, patches, pragmatic verification. |
| SRD-SCAF-004 | V4_Factory_Asset_SRD.md | Governance requirements for materializers, overlays, templates, patches, verification, governance. |
| TSD-SCAF-004 | V4_Factory_Asset_TSD.md | Materializer and overlay architecture with bounded verification. |
| CONOPS-SCAF-005 | V5_Factory_Asset_CONOPS.md | Hybrid asset + operational intelligence CONOPS. |
| SRD-SCAF-005 | V5_Factory_Asset_SRD.md | Hybrid storage, operational DB, lineage, dependency intelligence, artifact storage, innovation lab requirements. |
| TSD-SCAF-005 | V5_Factory_Asset_TSD.md | Hybrid storage topology, Postgres operational intelligence, object storage, dependency graph, Innovation Lab isolation. |
| GAP-SAAS-001 | Missing_SaaS_Platform_Components.html | Gap analysis and implementation backlog for missing SaaS platform capabilities. |
| ASSESS-ALIGN-001 | SRD and TSD Alignment Assessment for the SaaS Factory.html | Alignment assessment: conceptually aligned but not baseline-ready; traceability and implementation gaps. |
| ASSESS-ALIGN-002 | Alignment Assessment of the SaaS Factory Documents.html | Alignment assessment with specific breakdowns of strong and weak alignment. |
| REVIEW-TSD-001 | Fair Technical Review of the SaaS Factory TSD.html | Technical review: TSD is good architecture narrative but weak implementation-grade spec; needs ICD, schemas, manifest spec, VDD. |
| LAB-GOV-001 | innovation_lab_governance_architecture.html | Innovation Lab governance architecture: intent/knowledge, contracts, execution, verification, promotion, architectural memory. |

---

# 3. V6 Operating Principle

```text
Canonical capability assets remain file-based, versioned, diffable, reviewable, and reproducible.
Operational databases store derived execution intelligence: runs, lineage, telemetry, verification history, dependency graphs, promotions, rollback history, and analytics.
The kernel is the only mutation authority.
Operator surfaces and agents never bypass the kernel.
```

---

# 4. Strategic Intent

The factory exists to:

1. Manufacture reusable SaaS capability assets.
2. Assemble generated applications from governed assets.
3. Preserve traceability from concept to requirement to technical implementation to verification evidence.
4. Prevent agent drift, materializer entropy, template fragmentation, and uncontrolled runtime mutation.
5. Support continuous evolution through versioned assets, controlled promotion, reversible upgrades, and rollback-safe operations.

---

# 5. System Identity

The V6 system is a **single-kernel, multi-surface, asset-driven manufacturing platform**.

| Concept | V6 Meaning |
|---|---|
| Factory Kernel | Controlled lifecycle execution core |
| Factory Asset | Reusable governed capability package |
| Operator Surface | CLI, Web Control Plane, or MCP/Agent access path |
| Innovation Lab | Isolated capability engineering and experimentation zone |
| Asset Catalog | Promoted capability inventory with versions and evidence |
| Operational Intelligence | Database-backed lineage, telemetry, verification, analytics, and dependency graph records |
| Generated Product | Application or platform system assembled from verified assets |

---

# 6. Operational Layers

```mermaid
flowchart TB
    OPS["Operator Surfaces: CLI / Web / MCP"]
    KERNEL["Factory Kernel"]
    LAB["Innovation Lab"]
    FILES["Declarative File Assets"]
    DB["Operational Intelligence DB"]
    OBJ["Object Storage / Artifact Store"]
    CAT["Asset Catalog"]
    PROD["Generated Products"]

    OPS --> KERNEL
    LAB --> FILES
    LAB --> CAT
    KERNEL --> FILES
    KERNEL --> DB
    KERNEL --> OBJ
    KERNEL --> CAT
    KERNEL --> PROD
```

---

# 7. V-Model Alignment

```mermaid
flowchart TB
    subgraph LEFT["Definition and Decomposition"]
        C1["Business / Product-Line Need"]
        C2["CONOPS"]
        C3["SRD Requirements"]
        C4["Asset Contracts + Manifests"]
        C5["Provider Adapters + Materializers"]
        C6["Generated Product / Capability Package"]
    end

    subgraph RIGHT["Integration and Verification"]
        V1["Operational Validation"]
        V2["Requirements Verification"]
        V3["Contract Verification"]
        V4["Provider + Integration Verification"]
        V5["Scaffold / Materialization Verification"]
        V6["Runtime / Promotion Validation"]
    end

    C1 --> C2 --> C3 --> C4 --> C5 --> C6
    C1 -. validates against .-> V1
    C2 -. validates against .-> V1
    C3 -. validates against .-> V2
    C4 -. validates against .-> V3
    C5 -. validates against .-> V4
    C5 -. validates against .-> V5
    C6 -. validates against .-> V6
```

---

# 8. Core Lifecycle

## 8.1 Product Assembly Lifecycle

```mermaid
flowchart LR
    BP["Create Blueprint"] --> VAL["Validate Blueprint"]
    VAL --> COMP["Compose Assets"]
    COMP --> PLAN["Materialization Plan"]
    PLAN --> DRY["Dry Run + Diff"]
    DRY --> SNAP["Snapshot"]
    SNAP --> APPLY["Apply"]
    APPLY --> VER["Verification"]
    VER --> PROM["Promote"]
    VER --> RB["Rollback if failed"]
```

## 8.2 Factory Asset Lifecycle

```mermaid
flowchart LR
    IDEA["Capability Idea"] --> CONTRACT["Contract"]
    CONTRACT --> MANIFEST["Manifest"]
    MANIFEST --> PROVIDER["Provider Adapter"]
    PROVIDER --> MAT["Materializer"]
    MAT --> TELE["Telemetry Contract"]
    TELE --> VERIFY["Verification Profile"]
    VERIFY --> CAND["Candidate"]
    CAND --> PROM["Promoted Catalog Asset"]
```

## 8.3 Innovation Lab Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Experimental
    Experimental --> Candidate
    Candidate --> Verified
    Verified --> Promoted
    Promoted --> Deprecated
    Candidate --> Rejected
    Experimental --> Rejected
```

---

# 9. Operator Model

All operator surfaces call the same Kernel API.

| Surface | Purpose | Mutation Authority |
|---|---|---|
| CLI | Engineering operations, automation, local workflows | No direct mutation; kernel-mediated |
| Web Control Plane | Visualization, approvals, history, evidence review | No direct mutation; kernel-mediated |
| MCP / Agent Layer | Bounded AI-assisted engineering | No direct mutation; kernel-mediated |

All surfaces must produce operation records, telemetry, lineage updates, and verification evidence.

---

# 10. AI and Agent Operating Concept

AI agents are bounded engineering actors.

Agents may:

- propose plans
- draft assets
- generate candidate patches
- explain tradeoffs
- assist with verification evidence preparation

Agents shall not:

- mutate repositories directly
- write generated products directly
- bypass verification
- self-promote assets
- alter registry state directly
- silently change architecture memory

```mermaid
flowchart LR
    AGENT["AI Agent"] --> PLAN["Proposed Plan"]
    PLAN --> CONTRACT["Contract Check"]
    CONTRACT --> VERIFY["Verification"]
    VERIFY --> HUMAN["Human Gate"]
    HUMAN --> APPLY["Kernel Apply"]
    CONTRACT --> BLOCK["Blocked"]
    VERIFY --> BLOCK
    HUMAN --> REJECT["Rejected"]
```

---

# 11. Asset and Intelligence Separation

| Concern | Source of Truth | Examples |
|---|---|---|
| Declarative Assets | Git / package registry / artifact store | contracts, manifests, recipes, providers, materializers, templates, prompts, policies, verification profiles, telemetry schemas |
| Operational Intelligence | Database / telemetry store / object storage | runs, verification results, lineage, dependency graphs, telemetry events, logs, promotion history, rollback history, analytics |

The operational database supports the factory. It must not become the factory.

---

# 12. Missing Platform Capability Backlog Incorporated

The V6 baseline includes missing platform components as requirement domains rather than informal backlog notes.

| Capability | Priority | V6 Domain |
|---|---|---|
| API Gateway Platform | Critical | SCAF-API |
| Workflow and Process Platform | Critical | SCAF-WKF |
| Secrets and Configuration Platform | Critical | SCAF-CFG |
| Search Platform | High | SCAF-SEARCH |
| Real-Time Platform | High | SCAF-RT |
| Admin and Support Platform | High | SCAF-ADMIN |
| Observability Platform | High | SCAF-OBS |
| Policy Engine Platform | High | SCAF-POL |
| AI Capability Platform | High | SCAF-AI |
| Analytics Platform | Medium | SCAF-ANL |
| Multi-Region Runtime Platform | Future | Future extension |
| Plugin and Extension Platform | Future | Future extension |

---

# 13. Governance Rules

1. The kernel owns all mutation workflows.
2. All materialization shall be deterministic, replayable, and diff-visible.
3. All templates shall have ownership, compatibility, and version metadata.
4. All overlays shall be explicit, reversible, traceable, and bounded.
5. All patches shall be reversible and recorded immutably.
6. Verification shall be proportional to operational risk.
7. The system shall avoid recursive verification explosion.
8. Promotion shall require evidence.
9. Rollback shall be validated, not assumed.
10. Architectural memory shall constrain agents and future implementers.

---

# 14. Operational Roles

| Role | Responsibility |
|---|---|
| Architect | Defines boundaries, invariants, and pattern decisions |
| Component Engineer | Builds capability assets, contracts, providers, materializers |
| Platform Engineer | Maintains kernel, registry, operational DB, artifact stores |
| Security Engineer | Defines controls, policies, gates, and trust boundaries |
| Reviewer | Reviews contracts, diffs, verification, and promotion evidence |
| Operator | Executes lifecycle workflows through CLI/Web |
| Approver | Authorizes promotion, high-risk changes, and rollbacks |
| AI Agent | Accelerates bounded implementation under kernel control |

---

# 15. CONOPS-to-SRD Traceability

| Operational Need | SRD Domain(s) |
|---|---|
| Governed software manufacturing system | SCAF-GEN, SCAF-ARC, SCAF-KRN |
| Single kernel controlling lifecycle mutation | SCAF-ARC, SCAF-KRN, SCAF-OPS |
| Reusable capability asset manufacturing | SCAF-ASSET, SCAF-CON, SCAF-MAN, SCAF-PROV, SCAF-MAT, SCAF-PKG |
| Deterministic generation and materializer governance | SCAF-MAT, SCAF-OVR, SCAF-TPL, SCAF-PAT, SCAF-VER |
| Hybrid files + operational intelligence | SCAF-FILE, SCAF-DB, SCAF-LIN, SCAF-DEP, SCAF-ART |
| Innovation Lab isolation and promotion | SCAF-LAB, SCAF-CAT, SCAF-VER |
| AI containment and architectural memory | SCAF-AGT, SCAF-MEM, SCAF-SEC |
| Domain profile specialization | SCAF-DOM, SCAF-COMP, SCAF-UPG |
| Missing SaaS platform capability backlog | SCAF-API, SCAF-EVT, SCAF-WKF, SCAF-OBS, SCAF-AI, SCAF-SEARCH, SCAF-RT, SCAF-ADMIN, SCAF-CFG, SCAF-POL, SCAF-ANL |
| Verification, promotion, rollback, telemetry | SCAF-VER, SCAF-UPG, SCAF-TEL, SCAF-DAT |

---

# 16. Final Operational Principle

```text
The V6 SaaS Capability Asset Factory operates as a governed, traceable, deterministic capability manufacturing ecosystem where reusable assets are the engineering product, generated systems are verified compositions, and operational intelligence provides visibility without replacing declarative source control.
```
