# 02 System Context and Boundaries

Document ID: ARP-SCAF-V6-CONTEXT  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## System Context

The SaaS Capability Asset Factory operates between:

- human architects
- AI agents
- factory assets
- generated applications
- operational intelligence systems
- runtime operations platforms

## Context Diagram

```mermaid
flowchart TB

    HUMAN["Human Architect / Operator"]
    AGENT["AI Agent"]
    CLI["CLI"]
    WEB["Web Control Plane"]
    MCP["MCP / Agent Interface"]

    KERNEL["Factory Kernel"]

    ASSETS["Git-Based Factory Assets"]
    PKG["Package Registry"]
    DB["Operational PostgreSQL"]
    OBJ["Object Storage"]
    ROP["Runtime Operations Platform"]
    APPS["Generated SaaS Applications"]

    HUMAN --> CLI
    HUMAN --> WEB
    AGENT --> MCP

    CLI --> KERNEL
    WEB --> KERNEL
    MCP --> KERNEL

    KERNEL --> ASSETS
    KERNEL --> PKG
    KERNEL --> DB
    KERNEL --> OBJ
    KERNEL --> APPS

    APPS --> ROP
    ROP --> DB
    ROP --> OBJ
```

## Boundary Rules

| Boundary | Rule |
|---|---|
| Factory | Owns asset composition, generation, verification, promotion, rollback metadata, operation recording, lineage |
| Runtime Operations | Owns deployment, runtime config, secrets, observability, reliability, tenant operations |
| Generated Applications | Own application runtime behavior and tenant-facing workflows |
| Operators/Agents | May request actions but must not bypass the kernel |

## Critical Boundary Principle

```text
The factory builds and governs products.
The Runtime Operations Platform operates products.
The kernel controls factory mutation.
```
