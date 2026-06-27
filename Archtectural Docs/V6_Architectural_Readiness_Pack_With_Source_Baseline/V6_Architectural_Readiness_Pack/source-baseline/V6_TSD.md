# Technical Specification Document (TSD) — Unified SaaS Capability Asset Factory V6

**Document ID:** TSD-SCAF-006  
**Version:** 6.0.0  
**Status:** Draft Baseline Candidate  
**Parent SRD:** SRD-SCAF-006  
**Parent CONOPS:** CONOPS-SCAF-006

---

# 1. Purpose

This TSD defines the V6 implementation architecture for the Unified SaaS Capability Asset Factory.

It converts the V6 SRD requirement domains into technical subsystems, implementation contracts, traceability mappings, architectural patterns, example schemas, and verification evidence expectations.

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

# 3. System Topology

```mermaid
flowchart TB
    subgraph Operators
        CLI["CLI"]
        WEB["Web Control Plane"]
        MCP["MCP / Agent Layer"]
    end

    subgraph Kernel["Factory Kernel"]
        API["Kernel API"]
        BP["Blueprint Engine"]
        VAL["Blueprint Validator"]
        CMP["Composition Engine"]
        MAT["Materializer Runner"]
        VER["Verification Engine"]
        PROM["Promotion Engine"]
        UPG["Upgrade / Rollback Engine"]
        OPS["Operation Recorder"]
    end

    subgraph Assets["Declarative Assets"]
        CONTRACTS["Contracts"]
        MANIFESTS["Manifests"]
        PROVIDERS["Providers"]
        MATERIALIZERS["Materializers"]
        TEMPLATES["Templates"]
        POLICIES["Policies"]
        TELESCHEMAS["Telemetry Schemas"]
    end

    subgraph Intelligence["Operational Intelligence"]
        DB["Operational DB"]
        LINEAGE["Lineage"]
        DEPS["Dependency Graph"]
        TEL["Telemetry"]
        EVID["Verification Evidence"]
    end

    subgraph Storage["Artifact Stores"]
        PKG["Package Registry"]
        OBJ["Object Storage"]
        SNAP["Snapshots"]
    end

    CLI --> API
    WEB --> API
    MCP --> API
    API --> BP --> VAL --> CMP --> MAT --> VER --> PROM
    API --> UPG
    API --> OPS
    Kernel --> Assets
    Kernel --> Intelligence
    Kernel --> Storage
```

---

# 4. TSD Traceability Index

| TSD ID | Section | Maps To | Pattern(s) | Summary |
| --- | --- | --- | --- | --- |
| TSD-ARC-001 | System Topology and Single Kernel | SCAF-ARC, SCAF-KRN, SCAF-OPS | Layered Architecture, Command pattern | Defines the single controlled mutation core and shared operator access path. |
| TSD-KRN-001 | Kernel API and Service Boundary | SCAF-KRN, SCAF-OPS, SCAF-SEC | API Gateway, Facade | Defines canonical API for blueprint, compose, materialize, verify, promote, upgrade, rollback, inspect. |
| TSD-KRN-002 | Blueprint Engine | SCAF-KRN, SCAF-DOM, SCAF-COMP | Builder, Template Method | Normalizes product intent into a versioned blueprint. |
| TSD-KRN-003 | Blueprint Validation Engine | SCAF-KRN, SCAF-VER | Specification pattern | Validates blueprint schema, domain profile pinning, policy constraints, and required capabilities. |
| TSD-COMP-001 | Composition Engine | SCAF-COMP, SCAF-DEP, SCAF-ASSET | Dependency Resolver, DAG, Topological Sort | Resolves capability graph into deterministic composition plan. |
| TSD-ASSET-001 | Factory Asset Model | SCAF-ASSET, SCAF-PKG, SCAF-CAT | Package-centric architecture | Defines reusable capability package structure. |
| TSD-CON-001 | Contract Specification | SCAF-CON, SCAF-VER | Contract-first design | Defines APIs, events, schemas, provider expectations, compatibility rules. |
| TSD-MAN-001 | Manifest Specification | SCAF-MAN, SCAF-COMP, SCAF-DEP | Manifest-driven composition | Defines dependencies, providers, overlays, materializers, telemetry, verification bindings. |
| TSD-PROV-001 | Provider Adapter Architecture | SCAF-PROV, SCAF-CON | Adapter, Ports and Adapters | Isolates providers behind contracts and compatibility matrices. |
| TSD-MAT-001 | Materializer Architecture | SCAF-MAT, SCAF-FILE, SCAF-ART | Deterministic generation, Builder | Generates artifacts only through plan/dry-run/apply workflow. |
| TSD-OVR-001 | Overlay Resolution Architecture | SCAF-OVR, SCAF-CFG | Layered configuration | Defines deterministic overlay order: base, provider, environment, policy, runtime override. |
| TSD-TPL-001 | Template Governance Architecture | SCAF-TPL, SCAF-MAT | Template Method | Governs ownership, provider compatibility, environment support, semver compatibility. |
| TSD-PAT-001 | Patch Management Architecture | SCAF-PAT, SCAF-UPG | Command, Memento | Defines reversible, immutable, replayable patch records. |
| TSD-VER-001 | Verification Engine | SCAF-VER, SCAF-SEC, SCAF-TEL | Policy gate, Pipeline | Executes risk-based gates and produces evidence. |
| TSD-VER-002 | Hardness/Profile Engine | SCAF-VER, SCAF-SEC, SCAF-NFR | Policy-as-code | Loads domain/security/runtime hardness profiles. |
| TSD-LAB-001 | Innovation Lab Architecture | SCAF-LAB, SCAF-AGT, SCAF-MEM | Sandbox, Stage Gate | Isolates experimental capability engineering from promoted catalog assets. |
| TSD-AGT-001 | AI Agent Governance | SCAF-AGT, SCAF-MEM, SCAF-SEC | Human-in-the-loop, Command | Constrains agents to plan/verify/approve/apply workflows. |
| TSD-MEM-001 | Architectural Memory System | SCAF-MEM, SCAF-AGT | Knowledge base, Policy context | Stores intent, assumptions, invariants, tradeoffs, failures, and forbidden changes. |
| TSD-DOM-001 | Domain Profile Architecture | SCAF-DOM, SCAF-COMP, SCAF-UPG | Strategy, Versioned Profile | Specializes vocabulary, workflows, compliance, validation, telemetry. |
| TSD-DAT-001 | Registry and State Architecture | SCAF-DAT, SCAF-CAT, SCAF-LIN | Event log, Repository | Stores operations, snapshots, runs, catalog state, promotion/rollback history. |
| TSD-FILE-001 | Declarative Asset Storage | SCAF-FILE, SCAF-ASSET | Source-of-truth repository | Stores canonical assets in Git/files/package registries. |
| TSD-DB-001 | Operational Intelligence Database | SCAF-DB, SCAF-LIN, SCAF-DEP | Read model, Materialized view | Stores derived queryable intelligence and operational history. |
| TSD-ART-001 | Artifact Storage Architecture | SCAF-ART, SCAF-UPG | Immutable artifact store | Stores generated artifacts, reports, snapshots, rollback archives. |
| TSD-TEL-001 | Telemetry and Observability Architecture | SCAF-TEL, SCAF-OBS | Observability, Correlation ID | Defines operation, lifecycle, verification, promotion, rollback, and agent telemetry. |
| TSD-UPG-001 | Upgrade and Rollback Architecture | SCAF-UPG, SCAF-PAT, SCAF-ART | Memento, Saga-like compensation | Plans upgrades with dry-run, snapshot, apply, verify, promote, rollback. |
| TSD-SEC-001 | Security Architecture | SCAF-SEC, SCAF-AGT, SCAF-OPS | Zero Trust, RBAC/ABAC | Defines authN, authZ, secrets, signing, encryption, audit integrity, tenant isolation. |
| TSD-UI-001 | CLI Specification | SCAF-OPS, SCAF-GEN | Command-line interface | Defines CLI commands, JSON output, exit codes, dry-run/apply behavior. |
| TSD-UI-002 | Web Control Plane Specification | SCAF-OPS, SCAF-SEC, SCAF-TEL | BFF, Dashboard | Defines approval, history, diff, verification, promotion, rollback views. |
| TSD-MCP-001 | MCP / Agent Interface | SCAF-OPS, SCAF-AGT | Tool gateway | Defines bounded agent access to kernel functions. |
| TSD-API-001 | API Gateway Capability Package | SCAF-API | API Gateway, Rate Limiter | Reusable API governance, API keys, quotas, webhooks, analytics. |
| TSD-EVT-001 | Event Platform Capability Package | SCAF-EVT | Pub/Sub, Queue, DLQ | Reusable event bus, queues, DLQ, replay, schema registry. |
| TSD-WKF-001 | Workflow Platform Capability Package | SCAF-WKF | State Machine, Saga | Reusable long-running workflow, approvals, retries, compensation. |
| TSD-OBS-001 | Observability Capability Package | SCAF-OBS, SCAF-TEL | OpenTelemetry-style Observability | Reusable tracing, metrics, dashboards, alert routing, service maps. |
| TSD-AI-001 | AI Capability Package | SCAF-AI, SCAF-AGT, SCAF-MEM | Provider Adapter, RAG | Reusable model abstraction, prompt lifecycle, retrieval, tool runtime, memory. |
| TSD-SEARCH-001 | Search Capability Package | SCAF-SEARCH | Search Projection, Indexing Pipeline | Reusable full-text, vector, tenant-aware search and indexing. |
| TSD-RT-001 | Real-Time Capability Package | SCAF-RT, SCAF-EVT | WebSocket, Pub/Sub, Backpressure | Reusable subscriptions, presence, live sync, realtime distribution. |
| TSD-ADMIN-001 | Admin and Support Capability Package | SCAF-ADMIN, SCAF-SEC | Privileged Operations, Audit | Reusable admin console, support tooling, impersonation, tenant repair. |
| TSD-CFG-001 | Secrets and Configuration Capability Package | SCAF-CFG, SCAF-SEC, SCAF-OVR | Config hierarchy, Secrets Vault | Runtime configuration, secret lifecycle, env resolution, feature config. |
| TSD-POL-001 | Policy Engine Capability Package | SCAF-POL, SCAF-SEC, SCAF-VER | Policy-as-code | Runtime policy evaluation, registry, deployment enforcement, waivers. |
| TSD-ANL-001 | Analytics Capability Package | SCAF-ANL, SCAF-DB | ETL, Materialized View | Event analytics, reports, dashboards, tenant analytics, BI aggregation. |
| TSD-NFR-001 | Non-Functional Architecture | SCAF-NFR | Quality Attribute Scenarios | Defines determinism, scalability, performance, maintainability, recovery, compatibility budgets. |

---


# 5. Core Data and Interface Examples

## 5.1 Kernel Operation Record

```json
{
  "operationId": "op-2026-000001",
  "actor": "user:architect@example.com",
  "surface": "cli|web|mcp",
  "command": "asset.promote",
  "dryRun": false,
  "sourceAssets": ["auth-core@1.2.0"],
  "plannedChanges": {"create": [], "modify": [], "delete": []},
  "verificationRunId": "ver-000001",
  "snapshotId": "snap-000001",
  "result": "success|failed|blocked|rolled_back",
  "timestamp": "2026-05-26T00:00:00Z"
}
```

## 5.2 Factory Asset Manifest

```yaml
asset:
  id: auth-core
  version: 1.2.0
  owner: identity-platform
  lifecycle: promoted

contracts:
  - auth-api:v1
  - session-management:v1

providers:
  - id: auth0-provider
    compatibleWith: ">=1.0.0 <2.0.0"
  - id: clerk-provider
    compatibleWith: ">=1.0.0 <2.0.0"

dependencies:
  - tenant-core@^1.0.0

overlays:
  order: [base, provider, environment, policy]

materializers:
  - nextjs-materializer@1.1.0
  - terraform-materializer@1.0.0

verification:
  profiles:
    - contract-integrity
    - provider-compatibility
    - upgrade-safety

telemetry:
  schemas:
    - auth.events.v1
    - auth.metrics.v1

upgradePolicies:
  - semver-rules
  - rollback-required
```

## 5.3 Composition Plan

```json
{
  "compositionId": "cmp-000001",
  "blueprintId": "bp-000001",
  "assets": [
    {"id": "tenant-core", "version": "1.0.0", "provider": "postgres"},
    {"id": "auth-core", "version": "1.2.0", "provider": "auth0"}
  ],
  "dependencyOrder": ["tenant-core", "auth-core"],
  "overlays": ["base", "provider", "environment", "policy"],
  "verificationProfiles": ["contract-integrity", "dependency-safety", "provider-compatibility"]
}
```

## 5.4 Verification Evidence

```json
{
  "verificationRunId": "ver-000001",
  "operationId": "op-2026-000001",
  "profile": "contract-integrity",
  "result": "passed",
  "gates": [
    {"name": "schema-validation", "result": "passed"},
    {"name": "provider-compatibility", "result": "passed"},
    {"name": "dependency-safety", "result": "passed"}
  ],
  "waivers": [],
  "evidenceArtifacts": ["s3://factory-evidence/ver-000001/report.json"]
}
```

## 5.5 Upgrade Plan

```yaml
upgrade:
  id: upg-000001
  from: auth-core@1.2.0
  to: auth-core@1.3.0
  mode: dry-run-first
  requiredGates:
    - compatibility-analysis
    - migration-validation
    - rollback-validation
  snapshotRequired: true
  rollbackPlan:
    strategy: restore-snapshot
    verifyAfterRollback: true
```


---

# 6. Detailed Technical Specifications

## TSD-ARC-001 — System Topology and Single Kernel

**Maps to SRD domains:** SCAF-ARC, SCAF-KRN, SCAF-OPS  
**Primary patterns:** Layered Architecture, Command pattern

**Summary:** Defines the single controlled mutation core and shared operator access path.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-arc-001
owner: platform-architecture
mapsTo: [SCAF-ARC, SCAF-KRN, SCAF-OPS]
patterns: [Layered Architecture, Command pattern]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-ARC-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-KRN-001 — Kernel API and Service Boundary

**Maps to SRD domains:** SCAF-KRN, SCAF-OPS, SCAF-SEC  
**Primary patterns:** API Gateway, Facade

**Summary:** Defines canonical API for blueprint, compose, materialize, verify, promote, upgrade, rollback, inspect.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-krn-001
owner: platform-architecture
mapsTo: [SCAF-KRN, SCAF-OPS, SCAF-SEC]
patterns: [API Gateway, Facade]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-KRN-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-KRN-002 — Blueprint Engine

**Maps to SRD domains:** SCAF-KRN, SCAF-DOM, SCAF-COMP  
**Primary patterns:** Builder, Template Method

**Summary:** Normalizes product intent into a versioned blueprint.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-krn-002
owner: platform-architecture
mapsTo: [SCAF-KRN, SCAF-DOM, SCAF-COMP]
patterns: [Builder, Template Method]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-KRN-002-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-KRN-003 — Blueprint Validation Engine

**Maps to SRD domains:** SCAF-KRN, SCAF-VER  
**Primary patterns:** Specification pattern

**Summary:** Validates blueprint schema, domain profile pinning, policy constraints, and required capabilities.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-krn-003
owner: platform-architecture
mapsTo: [SCAF-KRN, SCAF-VER]
patterns: [Specification pattern]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-KRN-003-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-COMP-001 — Composition Engine

**Maps to SRD domains:** SCAF-COMP, SCAF-DEP, SCAF-ASSET  
**Primary patterns:** Dependency Resolver, DAG, Topological Sort

**Summary:** Resolves capability graph into deterministic composition plan.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-comp-001
owner: platform-architecture
mapsTo: [SCAF-COMP, SCAF-DEP, SCAF-ASSET]
patterns: [Dependency Resolver, DAG, Topological Sort]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-COMP-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-ASSET-001 — Factory Asset Model

**Maps to SRD domains:** SCAF-ASSET, SCAF-PKG, SCAF-CAT  
**Primary patterns:** Package-centric architecture

**Summary:** Defines reusable capability package structure.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-asset-001
owner: platform-architecture
mapsTo: [SCAF-ASSET, SCAF-PKG, SCAF-CAT]
patterns: [Package-centric architecture]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-ASSET-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-CON-001 — Contract Specification

**Maps to SRD domains:** SCAF-CON, SCAF-VER  
**Primary patterns:** Contract-first design

**Summary:** Defines APIs, events, schemas, provider expectations, compatibility rules.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-con-001
owner: platform-architecture
mapsTo: [SCAF-CON, SCAF-VER]
patterns: [Contract-first design]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-CON-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-MAN-001 — Manifest Specification

**Maps to SRD domains:** SCAF-MAN, SCAF-COMP, SCAF-DEP  
**Primary patterns:** Manifest-driven composition

**Summary:** Defines dependencies, providers, overlays, materializers, telemetry, verification bindings.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-man-001
owner: platform-architecture
mapsTo: [SCAF-MAN, SCAF-COMP, SCAF-DEP]
patterns: [Manifest-driven composition]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-MAN-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-PROV-001 — Provider Adapter Architecture

**Maps to SRD domains:** SCAF-PROV, SCAF-CON  
**Primary patterns:** Adapter, Ports and Adapters

**Summary:** Isolates providers behind contracts and compatibility matrices.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-prov-001
owner: platform-architecture
mapsTo: [SCAF-PROV, SCAF-CON]
patterns: [Adapter, Ports and Adapters]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-PROV-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-MAT-001 — Materializer Architecture

**Maps to SRD domains:** SCAF-MAT, SCAF-FILE, SCAF-ART  
**Primary patterns:** Deterministic generation, Builder

**Summary:** Generates artifacts only through plan/dry-run/apply workflow.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-mat-001
owner: platform-architecture
mapsTo: [SCAF-MAT, SCAF-FILE, SCAF-ART]
patterns: [Deterministic generation, Builder]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-MAT-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-OVR-001 — Overlay Resolution Architecture

**Maps to SRD domains:** SCAF-OVR, SCAF-CFG  
**Primary patterns:** Layered configuration

**Summary:** Defines deterministic overlay order: base, provider, environment, policy, runtime override.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-ovr-001
owner: platform-architecture
mapsTo: [SCAF-OVR, SCAF-CFG]
patterns: [Layered configuration]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-OVR-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-TPL-001 — Template Governance Architecture

**Maps to SRD domains:** SCAF-TPL, SCAF-MAT  
**Primary patterns:** Template Method

**Summary:** Governs ownership, provider compatibility, environment support, semver compatibility.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-tpl-001
owner: platform-architecture
mapsTo: [SCAF-TPL, SCAF-MAT]
patterns: [Template Method]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-TPL-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-PAT-001 — Patch Management Architecture

**Maps to SRD domains:** SCAF-PAT, SCAF-UPG  
**Primary patterns:** Command, Memento

**Summary:** Defines reversible, immutable, replayable patch records.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-pat-001
owner: platform-architecture
mapsTo: [SCAF-PAT, SCAF-UPG]
patterns: [Command, Memento]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-PAT-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-VER-001 — Verification Engine

**Maps to SRD domains:** SCAF-VER, SCAF-SEC, SCAF-TEL  
**Primary patterns:** Policy gate, Pipeline

**Summary:** Executes risk-based gates and produces evidence.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-ver-001
owner: platform-architecture
mapsTo: [SCAF-VER, SCAF-SEC, SCAF-TEL]
patterns: [Policy gate, Pipeline]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-VER-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-VER-002 — Hardness/Profile Engine

**Maps to SRD domains:** SCAF-VER, SCAF-SEC, SCAF-NFR  
**Primary patterns:** Policy-as-code

**Summary:** Loads domain/security/runtime hardness profiles.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-ver-002
owner: platform-architecture
mapsTo: [SCAF-VER, SCAF-SEC, SCAF-NFR]
patterns: [Policy-as-code]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-VER-002-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-LAB-001 — Innovation Lab Architecture

**Maps to SRD domains:** SCAF-LAB, SCAF-AGT, SCAF-MEM  
**Primary patterns:** Sandbox, Stage Gate

**Summary:** Isolates experimental capability engineering from promoted catalog assets.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-lab-001
owner: platform-architecture
mapsTo: [SCAF-LAB, SCAF-AGT, SCAF-MEM]
patterns: [Sandbox, Stage Gate]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-LAB-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-AGT-001 — AI Agent Governance

**Maps to SRD domains:** SCAF-AGT, SCAF-MEM, SCAF-SEC  
**Primary patterns:** Human-in-the-loop, Command

**Summary:** Constrains agents to plan/verify/approve/apply workflows.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-agt-001
owner: platform-architecture
mapsTo: [SCAF-AGT, SCAF-MEM, SCAF-SEC]
patterns: [Human-in-the-loop, Command]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-AGT-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-MEM-001 — Architectural Memory System

**Maps to SRD domains:** SCAF-MEM, SCAF-AGT  
**Primary patterns:** Knowledge base, Policy context

**Summary:** Stores intent, assumptions, invariants, tradeoffs, failures, and forbidden changes.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-mem-001
owner: platform-architecture
mapsTo: [SCAF-MEM, SCAF-AGT]
patterns: [Knowledge base, Policy context]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-MEM-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-DOM-001 — Domain Profile Architecture

**Maps to SRD domains:** SCAF-DOM, SCAF-COMP, SCAF-UPG  
**Primary patterns:** Strategy, Versioned Profile

**Summary:** Specializes vocabulary, workflows, compliance, validation, telemetry.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-dom-001
owner: platform-architecture
mapsTo: [SCAF-DOM, SCAF-COMP, SCAF-UPG]
patterns: [Strategy, Versioned Profile]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-DOM-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-DAT-001 — Registry and State Architecture

**Maps to SRD domains:** SCAF-DAT, SCAF-CAT, SCAF-LIN  
**Primary patterns:** Event log, Repository

**Summary:** Stores operations, snapshots, runs, catalog state, promotion/rollback history.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-dat-001
owner: platform-architecture
mapsTo: [SCAF-DAT, SCAF-CAT, SCAF-LIN]
patterns: [Event log, Repository]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-DAT-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-FILE-001 — Declarative Asset Storage

**Maps to SRD domains:** SCAF-FILE, SCAF-ASSET  
**Primary patterns:** Source-of-truth repository

**Summary:** Stores canonical assets in Git/files/package registries.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-file-001
owner: platform-architecture
mapsTo: [SCAF-FILE, SCAF-ASSET]
patterns: [Source-of-truth repository]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-FILE-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-DB-001 — Operational Intelligence Database

**Maps to SRD domains:** SCAF-DB, SCAF-LIN, SCAF-DEP  
**Primary patterns:** Read model, Materialized view

**Summary:** Stores derived queryable intelligence and operational history.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-db-001
owner: platform-architecture
mapsTo: [SCAF-DB, SCAF-LIN, SCAF-DEP]
patterns: [Read model, Materialized view]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-DB-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-ART-001 — Artifact Storage Architecture

**Maps to SRD domains:** SCAF-ART, SCAF-UPG  
**Primary patterns:** Immutable artifact store

**Summary:** Stores generated artifacts, reports, snapshots, rollback archives.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-art-001
owner: platform-architecture
mapsTo: [SCAF-ART, SCAF-UPG]
patterns: [Immutable artifact store]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-ART-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-TEL-001 — Telemetry and Observability Architecture

**Maps to SRD domains:** SCAF-TEL, SCAF-OBS  
**Primary patterns:** Observability, Correlation ID

**Summary:** Defines operation, lifecycle, verification, promotion, rollback, and agent telemetry.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-tel-001
owner: platform-architecture
mapsTo: [SCAF-TEL, SCAF-OBS]
patterns: [Observability, Correlation ID]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-TEL-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-UPG-001 — Upgrade and Rollback Architecture

**Maps to SRD domains:** SCAF-UPG, SCAF-PAT, SCAF-ART  
**Primary patterns:** Memento, Saga-like compensation

**Summary:** Plans upgrades with dry-run, snapshot, apply, verify, promote, rollback.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-upg-001
owner: platform-architecture
mapsTo: [SCAF-UPG, SCAF-PAT, SCAF-ART]
patterns: [Memento, Saga-like compensation]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-UPG-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-SEC-001 — Security Architecture

**Maps to SRD domains:** SCAF-SEC, SCAF-AGT, SCAF-OPS  
**Primary patterns:** Zero Trust, RBAC/ABAC

**Summary:** Defines authN, authZ, secrets, signing, encryption, audit integrity, tenant isolation.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-sec-001
owner: platform-architecture
mapsTo: [SCAF-SEC, SCAF-AGT, SCAF-OPS]
patterns: [Zero Trust, RBAC/ABAC]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-SEC-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-UI-001 — CLI Specification

**Maps to SRD domains:** SCAF-OPS, SCAF-GEN  
**Primary patterns:** Command-line interface

**Summary:** Defines CLI commands, JSON output, exit codes, dry-run/apply behavior.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-ui-001
owner: platform-architecture
mapsTo: [SCAF-OPS, SCAF-GEN]
patterns: [Command-line interface]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-UI-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-UI-002 — Web Control Plane Specification

**Maps to SRD domains:** SCAF-OPS, SCAF-SEC, SCAF-TEL  
**Primary patterns:** BFF, Dashboard

**Summary:** Defines approval, history, diff, verification, promotion, rollback views.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-ui-002
owner: platform-architecture
mapsTo: [SCAF-OPS, SCAF-SEC, SCAF-TEL]
patterns: [BFF, Dashboard]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-UI-002-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-MCP-001 — MCP / Agent Interface

**Maps to SRD domains:** SCAF-OPS, SCAF-AGT  
**Primary patterns:** Tool gateway

**Summary:** Defines bounded agent access to kernel functions.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-mcp-001
owner: platform-architecture
mapsTo: [SCAF-OPS, SCAF-AGT]
patterns: [Tool gateway]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-MCP-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-API-001 — API Gateway Capability Package

**Maps to SRD domains:** SCAF-API  
**Primary patterns:** API Gateway, Rate Limiter

**Summary:** Reusable API governance, API keys, quotas, webhooks, analytics.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-api-001
owner: platform-architecture
mapsTo: [SCAF-API]
patterns: [API Gateway, Rate Limiter]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-API-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-EVT-001 — Event Platform Capability Package

**Maps to SRD domains:** SCAF-EVT  
**Primary patterns:** Pub/Sub, Queue, DLQ

**Summary:** Reusable event bus, queues, DLQ, replay, schema registry.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-evt-001
owner: platform-architecture
mapsTo: [SCAF-EVT]
patterns: [Pub/Sub, Queue, DLQ]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-EVT-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-WKF-001 — Workflow Platform Capability Package

**Maps to SRD domains:** SCAF-WKF  
**Primary patterns:** State Machine, Saga

**Summary:** Reusable long-running workflow, approvals, retries, compensation.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-wkf-001
owner: platform-architecture
mapsTo: [SCAF-WKF]
patterns: [State Machine, Saga]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-WKF-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-OBS-001 — Observability Capability Package

**Maps to SRD domains:** SCAF-OBS, SCAF-TEL  
**Primary patterns:** OpenTelemetry-style Observability

**Summary:** Reusable tracing, metrics, dashboards, alert routing, service maps.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-obs-001
owner: platform-architecture
mapsTo: [SCAF-OBS, SCAF-TEL]
patterns: [OpenTelemetry-style Observability]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-OBS-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-AI-001 — AI Capability Package

**Maps to SRD domains:** SCAF-AI, SCAF-AGT, SCAF-MEM  
**Primary patterns:** Provider Adapter, RAG

**Summary:** Reusable model abstraction, prompt lifecycle, retrieval, tool runtime, memory.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-ai-001
owner: platform-architecture
mapsTo: [SCAF-AI, SCAF-AGT, SCAF-MEM]
patterns: [Provider Adapter, RAG]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-AI-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-SEARCH-001 — Search Capability Package

**Maps to SRD domains:** SCAF-SEARCH  
**Primary patterns:** Search Projection, Indexing Pipeline

**Summary:** Reusable full-text, vector, tenant-aware search and indexing.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-search-001
owner: platform-architecture
mapsTo: [SCAF-SEARCH]
patterns: [Search Projection, Indexing Pipeline]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-SEARCH-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-RT-001 — Real-Time Capability Package

**Maps to SRD domains:** SCAF-RT, SCAF-EVT  
**Primary patterns:** WebSocket, Pub/Sub, Backpressure

**Summary:** Reusable subscriptions, presence, live sync, realtime distribution.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-rt-001
owner: platform-architecture
mapsTo: [SCAF-RT, SCAF-EVT]
patterns: [WebSocket, Pub/Sub, Backpressure]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-RT-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-ADMIN-001 — Admin and Support Capability Package

**Maps to SRD domains:** SCAF-ADMIN, SCAF-SEC  
**Primary patterns:** Privileged Operations, Audit

**Summary:** Reusable admin console, support tooling, impersonation, tenant repair.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-admin-001
owner: platform-architecture
mapsTo: [SCAF-ADMIN, SCAF-SEC]
patterns: [Privileged Operations, Audit]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-ADMIN-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-CFG-001 — Secrets and Configuration Capability Package

**Maps to SRD domains:** SCAF-CFG, SCAF-SEC, SCAF-OVR  
**Primary patterns:** Config hierarchy, Secrets Vault

**Summary:** Runtime configuration, secret lifecycle, env resolution, feature config.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-cfg-001
owner: platform-architecture
mapsTo: [SCAF-CFG, SCAF-SEC, SCAF-OVR]
patterns: [Config hierarchy, Secrets Vault]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-CFG-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-POL-001 — Policy Engine Capability Package

**Maps to SRD domains:** SCAF-POL, SCAF-SEC, SCAF-VER  
**Primary patterns:** Policy-as-code

**Summary:** Runtime policy evaluation, registry, deployment enforcement, waivers.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-pol-001
owner: platform-architecture
mapsTo: [SCAF-POL, SCAF-SEC, SCAF-VER]
patterns: [Policy-as-code]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-POL-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-ANL-001 — Analytics Capability Package

**Maps to SRD domains:** SCAF-ANL, SCAF-DB  
**Primary patterns:** ETL, Materialized View

**Summary:** Event analytics, reports, dashboards, tenant analytics, BI aggregation.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-anl-001
owner: platform-architecture
mapsTo: [SCAF-ANL, SCAF-DB]
patterns: [ETL, Materialized View]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-ANL-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.
## TSD-NFR-001 — Non-Functional Architecture

**Maps to SRD domains:** SCAF-NFR  
**Primary patterns:** Quality Attribute Scenarios

**Summary:** Defines determinism, scalability, performance, maintainability, recovery, compatibility budgets.

**Engineering problem solved:** The associated requirements create a need for a bounded implementation structure that is deterministic, testable, traceable, and enforceable through kernel-mediated workflows.

**Implementation specification:**

- Define a machine-readable schema or interface for this subsystem.
- Emit operation records for every state-changing action.
- Bind subsystem actions to verification gates and telemetry events.
- Preserve lineage to source assets, versions, providers, overlays, patches, and actors.
- Expose read models for CLI, Web Control Plane, and MCP where appropriate.

**Example artifact:**

```yaml
id: tsd-nfr-001
owner: platform-architecture
mapsTo: [SCAF-NFR]
patterns: [Quality Attribute Scenarios]
evidence:
  - operation-record
  - verification-result
  - lineage-entry
```

**Verification evidence:** TSD-NFR-001-VERIFICATION-REPORT, operation record, telemetry trace, and any required domain-specific evidence.


---

# 7. Requirement-to-TSD Traceability Matrix

| SRD Domain | Primary TSD Sections |
|---|---|
| SCAF-GEN | TSD-ARC-001, TSD-KRN-001, TSD-NFR-001 |
| SCAF-ARC | TSD-ARC-001, TSD-KRN-001 |
| SCAF-KRN | TSD-KRN-001, TSD-KRN-002, TSD-KRN-003 |
| SCAF-OPS | TSD-UI-001, TSD-UI-002, TSD-MCP-001, TSD-TEL-001 |
| SCAF-ASSET | TSD-ASSET-001, TSD-CON-001, TSD-MAN-001 |
| SCAF-CON | TSD-CON-001, TSD-VER-001 |
| SCAF-MAN | TSD-MAN-001, TSD-COMP-001 |
| SCAF-PROV | TSD-PROV-001, TSD-VER-001 |
| SCAF-MAT | TSD-MAT-001, TSD-OVR-001, TSD-TPL-001, TSD-PAT-001 |
| SCAF-OVR | TSD-OVR-001, TSD-CFG-001 |
| SCAF-TPL | TSD-TPL-001 |
| SCAF-PAT | TSD-PAT-001, TSD-UPG-001 |
| SCAF-PKG | TSD-ASSET-001, TSD-FILE-001, TSD-ART-001 |
| SCAF-COMP | TSD-COMP-001, TSD-DEP-001 equivalent under TSD-COMP-001/TSD-DB-001 |
| SCAF-CAT | TSD-ASSET-001, TSD-DAT-001, TSD-LAB-001 |
| SCAF-LAB | TSD-LAB-001, TSD-AGT-001 |
| SCAF-DOM | TSD-DOM-001 |
| SCAF-AGT | TSD-AGT-001, TSD-MCP-001, TSD-MEM-001 |
| SCAF-MEM | TSD-MEM-001 |
| SCAF-VER | TSD-VER-001, TSD-VER-002 |
| SCAF-SEC | TSD-SEC-001, TSD-POL-001 |
| SCAF-TEL | TSD-TEL-001, TSD-OBS-001 |
| SCAF-UPG | TSD-UPG-001, TSD-PAT-001, TSD-ART-001 |
| SCAF-DAT | TSD-DAT-001, TSD-DB-001 |
| SCAF-FILE | TSD-FILE-001 |
| SCAF-DB | TSD-DB-001 |
| SCAF-LIN | TSD-DB-001, TSD-DAT-001, TSD-TEL-001 |
| SCAF-DEP | TSD-COMP-001, TSD-DB-001 |
| SCAF-ART | TSD-ART-001 |
| SCAF-API | TSD-API-001 |
| SCAF-EVT | TSD-EVT-001 |
| SCAF-WKF | TSD-WKF-001 |
| SCAF-OBS | TSD-OBS-001, TSD-TEL-001 |
| SCAF-AI | TSD-AI-001, TSD-AGT-001, TSD-MEM-001 |
| SCAF-SEARCH | TSD-SEARCH-001 |
| SCAF-RT | TSD-RT-001 |
| SCAF-ADMIN | TSD-ADMIN-001 |
| SCAF-CFG | TSD-CFG-001 |
| SCAF-POL | TSD-POL-001 |
| SCAF-ANL | TSD-ANL-001 |
| SCAF-NFR | TSD-NFR-001 |

---

# 8. Open Implementation Artifacts Required After V6

The previous reviews correctly identified that a TSD alone is not enough. The V6 baseline requires follow-on controlled implementation artifacts:

| Artifact | Purpose |
|---|---|
| ICD — Interface Control Document | Kernel API, CLI, Web, MCP, provider, and event interfaces |
| DDD — Data Definition Document | Registry, operation, snapshot, lineage, verification, telemetry schemas |
| VDD — Verification Description Document | Gate catalog, evidence, thresholds, waiver model, reports |
| Security Architecture / Threat Model | Trust boundaries, authorization, signing, secrets, audit integrity |
| Component Manifest Specification | Normative asset, contract, provider, materializer, telemetry, upgrade schema |
| Runbook Set | Backup, restore, rollback, incident, promotion, and operational procedures |

---

# 9. Final Technical Principle

```text
The V6 implementation shall keep mutation centralized, assets declarative, generation deterministic, verification bounded, telemetry mandatory, lineage queryable, and promotion evidence-driven.
```
