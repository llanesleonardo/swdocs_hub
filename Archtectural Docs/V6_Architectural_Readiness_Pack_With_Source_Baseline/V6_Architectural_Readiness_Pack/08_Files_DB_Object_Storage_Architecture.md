# 08 Files, DB, Object Storage Architecture

Document ID: ARP-SCAF-V6-STORAGE  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Core Rule

```text
Files = engineering truth
Database = operational intelligence
Object storage = large immutable evidence and artifacts
Package registry = promoted asset distribution
Asset catalog = governed logical view
```

## Storage Topology

```mermaid
flowchart TB

    GIT["Git/File Assets"]
    PKG["Package Registry"]
    DB["Operational PostgreSQL"]
    OBJ["Object Storage"]
    CAT["Logical Asset Catalog"]
    KERNEL["Factory Kernel"]

    KERNEL --> GIT
    KERNEL --> PKG
    KERNEL --> DB
    KERNEL --> OBJ

    GIT --> CAT
    PKG --> CAT
    DB --> CAT
    OBJ --> CAT
```

## File-Based Assets

File-based:

- asset definitions
- contracts
- manifests
- blueprints
- providers
- materializers
- overlays
- templates
- patches
- telemetry schemas
- verification profiles
- recipes
- upgrade policies

## Database Records

Database-managed:

- execution runs
- operation records
- dependency edges
- provider bindings
- verification results
- artifact lineage
- snapshots
- promotions
- rollbacks
- telemetry events
- template usage records
- patch execution records

## Source Reference Requirement

DB records derived from files must include:

```text
git_repo
git_ref
file_path
content_hash
schema_version
```

## Forbidden Designs

Do not:

- store canonical assets only in DB
- use files as the only run history
- store large artifacts in Postgres
- make object storage the catalog
- make asset catalog its own source of truth
- introduce graph DB before necessary
