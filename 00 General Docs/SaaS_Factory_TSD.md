# Technical Specification Document (TSD)

# CLI-First SaaS Factory Platform

**Document ID:** TSD-SF-001
**Version:** 1.0.0
**Status:** Draft

---

# 1. Purpose

This Technical Specification Document (TSD) defines the implementation architecture, runtime behavior, subsystem decomposition, execution flows, and technical interfaces required to implement the CLI-First SaaS Factory Platform.

This document derives from:

* CONOPS
* SRD
* Innovation Lab Governance Architecture
* SaaS Factory V2 Diagrams

This document maps implementation specifications to SRD requirements.

---

# 2. Traceability Model

| TSD ID      | SRD Mapping                     |
| ----------- | ------------------------------- |
| TSD-KRN-001 | SRD-KRN-001, SRD-KRN-003        |
| TSD-KRN-002 | SRD-KRN-004, SRD-CMP-006        |
| TSD-AGT-001 | SRD-AGT-001 through SRD-AGT-010 |
| TSD-VER-001 | SRD-VER-001 through SRD-VER-010 |
| TSD-DOM-001 | SRD-DOM-001 through SRD-DOM-010 |

---

# 3. System Topology

```mermaid
flowchart TB

    CLI["CLI"]
    WEB["Web Control Plane"]
    MCP["MCP / Agent Layer"]

    subgraph Kernel["Factory Kernel"]
        API["Kernel API"]
        BP["Blueprint Engine"]
        CMP["Composition Engine"]
        SCF["Scaffold Engine"]
        VER["Verification Engine"]
        PRM["Promotion Engine"]
        SNAP["Snapshot Manager"]
    end

    subgraph Assets["Factory Assets"]
        CAT["Component Catalog"]
        DOM["Domain Profiles"]
        REC["Line Recipes"]
        MEM["Architectural Memory"]
        VERP["Verification Profiles"]
    end

    subgraph State["Factory State"]
        REG["Registry"]
        HIST["Operation History"]
        TEL["Telemetry"]
        SNAPS["Snapshots"]
    end

    CLI --> API
    WEB --> API
    MCP --> API

    API --> BP
    API --> CMP
    API --> SCF
    API --> VER
    API --> PRM
    API --> SNAP

    BP --> DOM
    CMP --> CAT
    CMP --> REC
    VER --> VERP
    MCP --> MEM

    API --> REG
    API --> HIST
    API --> TEL
    SNAP --> SNAPS
```

---

# 4. Blueprint Engine

## TSD-KRN-001

### Maps To

* SRD-KRN-001
* SRD-KRN-002
* SRD-ARC-001

### Purpose

Normalize product intent into deterministic blueprints.

### Input

```json
{
  "productType": "saas-web",
  "domainProfile": "dentist:v2",
  "components": [
    "auth",
    "billing",
    "rbac"
  ]
}
```

### Output

```json
{
  "blueprintId": "bp-001",
  "resolvedStack": "nextjs-postgres",
  "verificationProfile": "hipaa-medium"
}
```

### Internal Modules

| Module             | Responsibility            |
| ------------------ | ------------------------- |
| SchemaValidator    | Validate blueprint schema |
| DomainResolver     | Resolve domain profiles   |
| StackResolver      | Select runtime stack      |
| VerificationBinder | Attach hardness profile   |

### Technical Constraints

* deterministic outputs
* immutable blueprint IDs
* schema validation mandatory
* domain version pinning required

---

# 5. Composition Engine

## TSD-KRN-002

### Maps To

* SRD-KRN-003
* SRD-CMP-006
* SRD-VER-002

### Purpose

Resolve capability graphs into deterministic component plans.

### Internal Flow

```mermaid
flowchart LR

    BP["Blueprint"]
    RES["Dependency Resolver"]
    CAT["Catalog"]
    PLAN["Component Plan"]

    BP --> RES
    CAT --> RES
    RES --> PLAN
```

### Technical Constraints

* deterministic graph ordering
* cycle detection
* semantic version compatibility
* provider conflict validation
* dependency boundary enforcement

### Output Artifact

```json
{
  "components": [
    {
      "capability": "auth",
      "provider": "auth-auth0",
      "version": "1.2.0"
    }
  ]
}
```

---

# 6. Scaffold Engine

## TSD-KRN-003

### Maps To

* SRD-KRN-004
* SRD-KRN-010
* SRD-UPG-003

### Purpose

Materialize product files from component plans.

### Execution Modes

| Mode    | Behavior                 |
| ------- | ------------------------ |
| dry-run | Compute changes only     |
| apply   | Write filesystem changes |

### Internal Pipeline

```mermaid
flowchart TB

    PLAN["Component Plan"]
    MAT["Materializers"]
    PATCH["Patch Generator"]
    VERIFY["Pre-Apply Validation"]
    APPLY["Filesystem Apply"]

    PLAN --> MAT
    MAT --> PATCH
    PATCH --> VERIFY
    VERIFY --> APPLY
```

### Generated Artifacts

* source code
* infrastructure manifests
* deployment descriptors
* telemetry configs
* verification configs

---

# 7. Verification Engine

## TSD-VER-001

### Maps To

* SRD-VER-001 through SRD-VER-010
* SRD-SEC-001 through SRD-SEC-010

### Purpose

Execute verification gates against generated products.

### Verification Types

| Verification | Purpose                      |
| ------------ | ---------------------------- |
| Contract     | Boundary enforcement         |
| Security     | ASVS/SSDF checks             |
| Dependency   | Illegal dependency detection |
| Telemetry    | Observability validation     |
| Deployment   | Deployability validation     |
| Upgrade      | Migration safety             |
| Rollback     | Recovery validation          |

---

# 8. Hardness Profiles

## TSD-VER-002

### Maps To

* SRD-VER-010
* SRD-SEC-001
* SRD-NFR-010

### Example

```yaml
profile: hipaa-medium

requirements:
  - encrypted-storage
  - audit-logging
  - tenant-isolation
  - signed-operation-records
```

### Runtime Behavior

* dynamically loads gates
* resolves environment constraints
* blocks promotion on failure

---

# 9. Innovation Lab

## TSD-LAB-001

### Maps To

* SRD-LAB-001 through SRD-LAB-010

### Purpose

Provide controlled capability engineering workflows.

### Component Lifecycle

```mermaid
stateDiagram-v2

    [*] --> Experimental
    Experimental --> Candidate
    Candidate --> Verified
    Verified --> Promoted
    Promoted --> Deprecated
```

### Promotion Gates

| Gate                | Purpose                    |
| ------------------- | -------------------------- |
| Verification        | Prevent unsafe promotion   |
| Telemetry Stability | Validate runtime behavior  |
| Upgrade Validation  | Ensure migration safety    |
| Contract Stability  | Prevent architecture drift |

---

# 10. Domain Profiles

## TSD-DOM-001

### Maps To

* SRD-DOM-001 through SRD-DOM-010

### Example

```yaml
domainProfile:
  id: dentist
  version: v2

entities:
  - patient
  - insurance_claim

compliance:
  - HIPAA
```

### Runtime Functions

* vocabulary injection
* schema extension
* workflow binding
* validation injection
* telemetry specialization

---

# 11. AI Governance

## TSD-AGT-001

### Maps To

* SRD-AGT-001 through SRD-AGT-010

### Constraints

* no direct filesystem access
* no direct git mutation
* no registry mutation
* no direct promotion execution

### Execution Flow

```mermaid
flowchart LR

    AGENT["AI Agent"]
    PLAN["Plan"]
    VERIFY["Verification"]
    APPROVE["Approval"]
    APPLY["Apply"]

    AGENT --> PLAN
    PLAN --> VERIFY
    VERIFY --> APPROVE
    APPROVE --> APPLY
```

---

# 12. Architectural Memory

## TSD-AGT-002

### Maps To

* SRD-AGT-007
* SRD-AGT-008

### Context Sources

| Source           | Purpose                       |
| ---------------- | ----------------------------- |
| Component Intent | Explain architectural purpose |
| Invariants       | Prevent unsafe mutation       |
| Failure History  | Avoid repeated mistakes       |
| Anti-Patterns    | Restrict dangerous generation |

### Example

```yaml
intent:
  purpose:
    "Provide HIPAA-safe intake"

invariants:
  - audit-logging
  - encrypted-storage
```

---

# 13. Registry Specifications

## TSD-DAT-001

### Maps To

* SRD-DAT-001 through SRD-DAT-010

### Registry Collections

| Collection   | Purpose               |
| ------------ | --------------------- |
| components   | Catalog entries       |
| products     | Product lineage       |
| runs         | Operation history     |
| snapshots    | Recovery points       |
| verification | Verification evidence |

---

# 14. Telemetry Specifications

## TSD-TEL-001

### Maps To

* SRD-TEL-001 through SRD-TEL-010

### Event Example

```json
{
  "eventType": "scaffold.completed",
  "operationId": "op-001",
  "component": "auth",
  "durationMs": 2042
}
```

### Telemetry Categories

* lifecycle
* verification
* upgrade
* rollback
* agent activity

---

# 15. Upgrade & Rollback

## TSD-UPG-001

### Maps To

* SRD-UPG-001 through SRD-UPG-010

### Upgrade Flow

```mermaid
flowchart LR

    PLAN["Plan"]
    SNAP["Snapshot"]
    APPLY["Apply"]
    VERIFY["Verify"]
    ROLLBACK["Rollback"]

    PLAN --> SNAP --> APPLY --> VERIFY
    VERIFY --> ROLLBACK
```

### Failure Behavior

* automatic rollback trigger
* snapshot restoration
* verification replay
* operation recording

---

# 16. Security Specifications

## TSD-SEC-001

### Maps To

* SRD-SEC-001 through SRD-SEC-010

### Security Layers

| Layer        | Responsibility      |
| ------------ | ------------------- |
| Auth         | Identity            |
| RBAC         | Authorization       |
| Verification | Security validation |
| Audit Logs   | Integrity           |

---

# 17. CLI Specifications

## TSD-UI-001

### Maps To

* SRD-UI-001
* SRD-GEN-006

### Example Commands

```bash
mfg blueprint create
mfg compose
mfg scaffold --dry-run
mfg verify
mfg promote
```

### CLI Behavior

* structured JSON output
* deterministic exit codes
* operation ID generation
* telemetry emission

---

# 18. Technical Principle

```text
The SaaS Factory implementation shall operate as a deterministic,
verification-first software manufacturing platform.

All operations must be:
- traceable
- replayable
- verifiable
- rollback-safe
- contract-constrained
```
