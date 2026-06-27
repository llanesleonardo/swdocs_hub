# Diagram Guide for the CLI-First SaaS Factory v2

## Overview

This document provides corrected Mermaid diagrams representing the major parts of the CLI‑First SaaS Factory architecture, including:

- Factory kernel
- Operator surfaces
- Assets and state
- Component Innovation Lab
- Domain profiles
- Upgrade and deployment flows
- Planning overlays

---

## High-Level Factory Architecture

```mermaid
flowchart TB

  subgraph Operator_Surfaces["Operator Surfaces"]
    CLI["CLI"]
    WEB["Web Control Plane"]
    MCP["MCP Agents"]
  end

  subgraph Factory_Kernel["Factory Kernel"]
    AUTHZ["Operator Auth & Authorization"]
    OPS["Operation Recorder"]
    BP["Blueprint Service"]
    CMP["Composition Service"]
    SCF["Scaffold Service"]
    VER["Verification Service"]
    PRM["Promotion Service"]
    HIS["History & Rollback"]
  end

  subgraph Factory_Assets["Factory Assets"]
    SCH["Schemas & Vocabulary"]
    REC["Line Recipes"]
    CAT["Component Catalog"]
    ART["Artifacts & Materializers"]
    HRD["Hardness & Verification Profiles"]
    DOM["Domain Profiles"]
  end

  subgraph Factory_State["Factory State"]
    REG["Registry"]
    TEL["Telemetry"]
    RUN["Run Snapshots"]
  end

  subgraph Product_Outputs["Product Outputs"]
    PROD["Generated Products"]
  end

  CLI --> AUTHZ
  WEB --> AUTHZ
  MCP --> AUTHZ

  AUTHZ --> OPS
  OPS --> BP --> CMP --> SCF --> VER --> PRM
  OPS --> HIS

  BP --> SCH
  CMP --> REC
  CMP --> CAT
  SCF --> ART
  VER --> HRD

  OPS --> REG
  OPS --> TEL
  SCF --> RUN
  SCF --> PROD
  VER --> PROD
  PRM --> REG
  HIS --> RUN
  HIS --> REG
```

---

## Main Product Assembly Line

```mermaid
flowchart LR

  A["Create Blueprint"] --> B["Validate Blueprint"]
  B --> C["Compose Components"]
  C --> D["Scaffold Product"]
  D --> E["Run Verification Profile"]
  E --> F["Promote to Verified"]

  subgraph Inputs
    BRF["Product Brief"]
    STK["Tech Stack File"]
    LNR["Line Recipe"]
    CAT["Component Catalog"]
  end

  BRF --> A
  STK --> A
  LNR --> C
  CAT --> C

  subgraph Outputs
    BLU["product.blueprint.json"]
    CPL["component-plan.json"]
    SCFR["scaffold-report.json"]
    VERF["verification-report.json"]
    REGV["verified-products registry"]
  end

  A --> BLU
  C --> CPL
  D --> SCFR
  E --> VERF
  F --> REGV
```

---

## Component Innovation Lab

```mermaid
flowchart TB

  subgraph Component_Innovation_Lab["Component Innovation Lab"]
    P1["Phase 1<br/>Define Contract"]
    P2["Phase 2<br/>Provider & Manifest"]
    P3["Phase 3<br/>Domain Profiles & Materializers"]
    P4["Phase 4<br/>Verification & Telemetry"]
    P5["Phase 5<br/>Promote Component"]
  end

  IDEA["Capability Idea"] --> P1
  P1 --> P2 --> P3 --> P4 --> P5

  subgraph Lab_Artifacts["Lab Artifacts"]
    CT["Contract Package Spec"]
    MF["Component Manifest"]
    AD["Provider Adapter"]
    MT["Materializer Spec"]
    VP["Verification Profile"]
    TM["Telemetry Contract"]
    UP["Upgrade Policy"]
  end

  P1 --> CT
  P2 --> MF
  P2 --> AD
  P3 --> MT
  P3 --> VP
  P4 --> TM
  P5 --> UP
```

---

## Domain Profiles and Vertical Variants

```mermaid
flowchart TB

  subgraph Domain_Profiles["Domain Profiles"]
    DENT["Dentist"]
    LAW["Lawyer"]
    ACCT["Accountant"]
  end

  subgraph Components["Components"]
    IF["Intake Form"]
    CM["Case Management"]
  end

  DENT --> IF
  LAW --> IF
  ACCT --> IF
  LAW --> CM

  BLU["Blueprint"] --> DENT
  BLU --> LAW
  BLU --> ACCT
```

---

## Component Promotion Flow

```mermaid
flowchart LR

  subgraph Lab
    P5["Promote Component"]
  end

  P5 --> CE["Catalog Entry"]

  subgraph Main_Factory["Main Factory"]
    BLU["Product Blueprint"]
    CMP["Compose Components"]
    CPL["Component Plan"]
  end

  CE --> CMP
  BLU --> CMP
  CMP --> CPL
```

---

## Development vs Upgrade Flow

```mermaid
flowchart TB

  subgraph Dev_Flow["Development Flow"]
    D1["Compose Components"]
    D2["Scaffold Product"]
    D3["Run Verification"]
  end

  D1 --> D2 --> D3

  subgraph Upgrade_Flow["Upgrade Flow"]
    U1["Plan Upgrade"]
    U2["Compose Components"]
    U3["Scaffold Under Snapshot"]
    U4["Run Verification"]
    U5["Promote to Verified"]
    U6["Rollback"]
  end

  U1 --> U2 --> U3 --> U4 --> U5
  U3 --> SNAP["New Snapshot"]
  U5 --> REG["Updated Registry"]
  U6 --> SNAP
```

---

## Planning Layer

```mermaid
flowchart TB

  subgraph Planning_Layer["Planning Layer"]
    SPR["Sprint"]
    T1["Design Auth Contract"]
    T2["Dentist Intake Profile"]
    T3["Lawyer Intake Profile"]
  end

  subgraph Component_Lab["Component Lab"]
    P1["Define Contract"]
    P3["Profiles & Materializers"]
  end

  SPR --> T1
  SPR --> T2
  SPR --> T3

  T1 -.-> P1
  T2 -.-> P3
  T3 -.-> P3
```

---

## End-to-End SaaS Factory View

```mermaid
flowchart TB

  subgraph Operator_Surfaces["Operator Surfaces"]
    CLI["CLI"]
    WEB["Web"]
  end

  subgraph Component_Lab["Component Lab"]
    LP1["Define Contract"]
    LP2["Provider & Manifest"]
    LP3["Profiles & Materializers"]
    LP4["Verification"]
    LP5["Promotion"]
  end

  subgraph Kernel["Kernel"]
    AUTHZ["Auth"]
    OPS["Operations"]
    BP["Blueprint"]
    CMP["Composition"]
    SCF["Scaffold"]
    VER["Verification"]
    PRM["Promotion"]
    HIS["History"]
  end

  subgraph Assets["Assets"]
    SCH["Schemas"]
    REC["Recipes"]
    CAT["Catalog"]
    DOM["Profiles"]
  end

  subgraph State["State"]
    REG["Registry"]
    TEL["Telemetry"]
    RUN["Snapshots"]
  end

  PROD["Generated Products"]

  CLI --> AUTHZ
  WEB --> AUTHZ

  AUTHZ --> OPS
  OPS --> BP --> CMP --> SCF --> VER --> PRM
  OPS --> HIS

  BP --> SCH
  CMP --> REC
  CMP --> CAT

  SCF --> DOM
  SCF --> PROD

  VER --> PROD

  OPS --> REG
  OPS --> TEL
  SCF --> RUN

  HIS --> RUN
  HIS --> REG
  PRM --> REG

  CAP["New Capability"] --> LP1 --> LP2 --> LP3 --> LP4 --> LP5
  LP3 --> DOM
  LP5 --> CAT
```
