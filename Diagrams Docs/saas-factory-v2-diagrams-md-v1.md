# Diagram Guide for the CLI‑First SaaS Factory v2
## Overview
This document provides example diagrams that visually represent the main elements of the **Merged Specification for a CLI‑First SaaS Factory – Version 2**, including the factory kernel, operator surfaces, assets, state, the Component Innovation Lab, domain profiles, and upgrade flows. The diagrams are expressed in Mermaid syntax so they can be rendered in tools that support GitHub‑Flavored Markdown diagrams.[^1]
## High‑Level Factory Architecture
This diagram shows the overall structure: operator surfaces calling a single kernel, which uses shared assets and maintains state to produce generated products.

```mermaid
flowchart TB
  subgraph Operator_Surfaces[Operator Surfaces]
    CLI[CLI]
    WEB[Web control plane]
    MCP[MCP agents]
  end

  subgraph Factory_Kernel[Factory Kernel]
    AUTHZ[Operator auth & authorization]
    OPS[Operation recorder]
    BP[Blueprint service]
    CMP[Composition service]
    SCF[Scaffold service]
    VER[Verification service]
    PRM[Promotion service]
    HIS[History & rollback]
  end

  subgraph Factory_Assets[Factory Assets]
    SCH[Schemas & vocabulary]
    REC[Line recipes]
    CAT[Component catalog]
    ART[Artifacts & materializers]
    HRD[Hardness & verification profiles]
    DOM[Domain profiles]
  end

  subgraph Factory_State[Factory State]
    REG[Registry]
    TEL[Telemetry]
    RUN[Run snapshots]
  end

  subgraph Product_Outputs[Product Outputs]
    PROD[Generated products]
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

This diagram encodes the single‑kernel, multi‑surface architecture described in the specification and shows how kernel services depend on shared assets and update factory state.[^1]
## Main Product Assembly Line (Recipe View)
The product assembly line is expressed as a line recipe that orders kernel services into a deterministic lifecycle for a product family (for example, `saas-web-v1`).[^1]

```mermaid
flowchart LR
  A[CreateBlueprint] --> B[ValidateBlueprint]
  B --> C[ComposeComponents]
  C --> D[ScaffoldProduct]
  D --> E[RunVerificationProfile]
  E --> F[PromoteToVerified]

  subgraph Inputs
    BRF[Product brief]
    STK[Tech stack file]
    LNR[Line recipe]
    CAT[Component catalog]
  end

  BRF --> A
  STK --> A
  LNR --> C
  CAT --> C

  subgraph Outputs
    BLU[product.blueprint.json]
    CPL[runs/..../component-plan.json]
    SCFR[runs/..../scaffold-report.json]
    VERF[runs/..../verification-report.json]
    REGV[verified-products registry]
  end

  A --> BLU
  C --> CPL
  D --> SCFR
  E --> VERF
  F --> REGV
```

This diagram shows how inputs (brief, stack, recipes, catalog) flow through the kernel lifecycle to produce blueprints, component plans, scaffold reports, verification reports, and verified registry entries.[^1]
## Component Innovation Lab – Phase Diagram
The Component Innovation Lab organizes component work into phases that lead to a promoted, catalog‑ready component.[^1]

```mermaid
flowchart TB
  subgraph Component_Innovation_Lab
    P1[Phase 1:\nDefine contract]
    P2[Phase 2:\nBase provider & manifest]
    P3[Phase 3:\nDomain profiles & materializers]
    P4[Phase 4:\nVerification & telemetry]
    P5[Phase 5:\nPromote component]
  end

  IDEA["Capability idea\n(e.g., auth, intake-form)"] --> P1
  P1 --> P2 --> P3 --> P4 --> P5

  subgraph Lab_Artifacts
    CT[Contract package spec]
    MF[Component manifest spec]
    AD[Provider adapter spec]
    MT[Materializer spec]
    VP[Verification profile]
    TM[Telemetry contract]
    UP[Upgrade policy]
  end

  P1 --> CT
  P2 --> MF
  P2 --> AD
  P3 --> MT
  P3 --> DOM[Domain profiles]
  P4 --> VP
  P4 --> TM
  P5 --> UP
  P5 --> CAT[Catalog entry]
```

This diagram visually encodes the lab phases and their outputs, aligning with the component lifecycle in the specification (contract, manifest, provider adapter, materializers, verification, telemetry, promotion, upgrade).[^1]
## Domain Profiles and Vertical Variants
Domain profiles sit in the Factory Assets layer and influence how components behave for different verticals (for example, dentist vs lawyer).[^1]

```mermaid
flowchart TB
  subgraph Domain_Profiles
    DENT[Dentist profile]
    LAW[Lawyer profile]
    ACCT[Accountant profile]
  end

  subgraph Components
    IF[intake-form component]
    CM[case-management component]
  end

  DENT --> IF
  LAW --> IF
  ACCT --> IF

  LAW --> CM

  subgraph Blueprint
    BLU[product.blueprint.json]
  end

  BLU --> DENT
  BLU --> LAW
  BLU --> ACCT
```

This diagram shows that a product blueprint selects a domain profile, which in turn configures components such as `intake-form` or `case-management` to scaffold domain‑specific fields and behavior. The factory remains single‑kernel; domains are expressed as profiles and component options, not separate factories.[^1]
## Component Promotion and Catalog Usage
Promoted components move from the Innovation Lab into the catalog, where they become available to the main product assembly line.[^1]

```mermaid
flowchart LR
  subgraph Lab
    P5[Phase 5:\nPromote component]
  end

  P5 --> CE["Catalog entry\n(capability, version, providers)"]

  subgraph Main_Factory
    BLU[Product blueprint]
    CMP[ComposeComponents]
    CPL[Component plan]
  end

  CE --> CMP
  BLU --> CMP
  CMP --> CPL
```

This diagram highlights the separation of concerns: the lab is responsible for preparing safe, promotable components; the main factory simply selects from the catalog when composing products.[^1]
## Development Scaffold vs Upgrade Run
The specification distinguishes between repeated scaffolds during development and structured upgrade runs for already‑verified products.[^1]

```mermaid
flowchart TB
  subgraph Dev_Flow[Development Flow]
    D1[ComposeComponents]
    D2["ScaffoldProduct (dev)"]
    D3[RunVerificationProfile]
  end

  D1 --> D2 --> D3

  subgraph Upgrade_Flow[Upgrade Flow for Verified Product]
    U1["Plan upgrade\n(new component/provider)"]
    U2[ComposeComponents]
    U3[ScaffoldProduct\nunder new snapshot]
    U4[RunVerificationProfile]
    U5[PromoteToVerified]
    U6["Rollback (if needed)"]
  end

  U1 --> U2 --> U3 --> U4 --> U5
  U3 --> SNAP[New snapshot]
  U5 --> REG[Updated registry]
  U6 --> SNAP
```

This diagram clarifies that repeated `ScaffoldProduct` runs are acceptable during development, while upgrades for verified products should follow a deliberate plan–compose–scaffold–verify–promote–rollback sequence.[^1]
## Planning Layer: Phases and Tasks
Phases and tasks for implementing components are modeled as a planning overlay that references lab phases but does not alter kernel behavior.[^1]

```mermaid
flowchart TB
  subgraph Planning_Layer
    SPR[Sprint]
    T1[Task: Design auth contract API]
    T2[Task: Implement dentist intake profile]
    T3[Task: Implement lawyer intake profile]
  end

  subgraph Component_Lab_Phasing
    P1[Phase 1: Define contract]
    P3[Phase 3: Domain profiles & materializers]
  end

  SPR --> T1
  SPR --> T2
  SPR --> T3

  T1 -. guides .-> P1
  T2 -. guides .-> P3
  T3 -. guides .-> P3
```

This diagram shows how sprints and tasks point into Component Lab phases, helping humans and agents coordinate work like domain‑specific form design, while preserving a clean separation from the kernel runtime model.[^1]
## Example End‑to‑End View
The final diagram ties operator surfaces, the main assembly line, the Innovation Lab, and domain profiles together into a single picture.

```mermaid
flowchart TB
  subgraph Operator_Surfaces
    CLI[CLI]
    WEB[Web control plane]
  end

  subgraph Component_Lab
    LP1[Define contract]
    LP2[Base provider & manifest]
    LP3[Domain profiles & materializers]
    LP4[Verification & telemetry]
    LP5[Promote component]
  end

  subgraph Kernel
    AUTHZ[Auth & authorization]
    OPS[Operation recorder]
    BP[Blueprint]
    CMP[Composition]
    SCF[Scaffold]
    VER[Verification]
    PRM[Promotion]
    HIS[History & rollback]
  end

  subgraph Assets
    SCH[Schemas]
    REC[Line recipes]
    CAT[Component catalog]
    DOM[Domain profiles]
  end

  subgraph State
    REG[Registry]
    TEL[Telemetry]
    RUN[Run snapshots]
  end

  PROD[Generated products]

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

  %% Component lab feeding catalog & domains
  CAP[New capability idea] --> LP1 --> LP2 --> LP3 --> LP4 --> LP5
  LP3 --> DOM
  LP5 --> CAT
```

This end‑to‑end view emphasises that there is one factory kernel, one component catalog, and one assembly‑line model. New capabilities are developed in the Component Innovation Lab, promoted into the catalog, and then consumed by blueprints and line recipes running through the kernel to produce domain‑aware SaaS products.[^1]

---

## References

1. [Merged-Specification-for-a-CLI-First-SaaS-Factory.docx](https://ppl-ai-file-upload.s3.amazonaws.com/web/direct-files/attachments/37036965/aebf85f6-fc00-4d94-8b3c-f17a09e0f517/Merged-Specification-for-a-CLI-First-SaaS-Factory.docx?AWSAccessKeyId=ASIA2F3EMEYEW2GUFAHZ&Signature=N4hEyEsRwgdqebxWHuNsM%2B6sljo%3D&x-amz-security-token=IQoJb3JpZ2luX2VjEFwaCXVzLWVhc3QtMSJGMEQCIA5kmSUJH6JYH9EORMs2Y9LfvDVirFkT2ESd6l6jCrEIAiADDUByOMnm%2BfYlgVkHRPCcTfIVnDhw%2BF0r5OxFlFaw7yrzBAglEAEaDDY5OTc1MzMwOTcwNSIMAHdbs4OD7yvqbyZcKtAEIkGwXCNI956AcEjI3Zw83hZtvALi0OU5%2BBzMmwb03kcHEqJTxDfA8OltL1KMgbZkQbhn0DbEa3jRTwcaV3KFNMf40G5btDVpOqNBDUJ1IWXKUEYyf8LCGkOYrfhjnKFlWdsvehEvM3teXIYL%2BEvWXqxkTDUiX7fXwh%2FQFyYD49y11sG4AruGEgajfaGiiOXFnW8QIEWQGlk0VWjJ3ppphNRT97q09PTWtN1Q0QiQ0hiIZ5SGBH5NuPZ96Ef4LEt5aRgcZiS0sBOkNlpaMw31BzHFEgiG25CGfShQanKVcWM980aJQee46R4RCSLogNKoUTyuimsFzEpNQNV%2BjjQsG3CPIpafi8fZBjAwPq9YdH3qiNic0vnZz395AuoMlVgTmSqzc%2FwloR7M%2FVj5E3cDYamoer0mt%2Fyzl7vJmKT0RRp%2BkW5CHVZ2%2BrPFKrDHUFbNph8gHkYRj1TUEKloxp%2FQbtpF22Q7EPibMSbOYXv3VLrkzFCfpHMN5ck0x23waEyFPP5gYMjTxsczyepW%2FHZSCXznED3Yan4mUWrfRWgwYB3KZ1AK9sZ41fn4rMIIynpWYN5k8TfwFe9XyFkFa72sj4LeMIGwA%2FiolhHljz0Q46m%2FNTc1tDFvj9tAFjxgPNs6XyexQoGMBIbbC1QcMSuTsYsUqfc36JBPj7Js8TeRb1r4dOWk0Gr1TMQjTa%2FV68AyQJJ7JBLq2eK3jnLUED5P%2FVOP2vbBzKPC9S1%2BuZbDM3Xt8c83esw%2FuyzbfEBrtGFMT3xWdMivwI1pFieuJmPDOTCJ7MLQBjqZAfkIWboRvPHLwLcFufdtmJxQwqkORVds8GMGI2smBUYSSW4yRh5hXJBI0vLgN9Yy8tlT2WnE34tKwOHko%2FTaCw03qQIj8AIMErCdVKSho2Z2nn8u0fL4U7N8hkzj1C%2FHJmcjSh%2FVOS5RPebkwPd3kwPVSqtNcTTg2DSYmqUZMyfw8aemqYpUWzWBYhtesc4hFKYXEbL7I4XR2g%3D%3D&Expires=1779483612) - The two uploaded documents already converge on the right core idea one factory kernel, one component...

