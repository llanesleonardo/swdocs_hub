# 07 Factory Asset Architecture

Document ID: ARP-SCAF-V6-ASSET  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Factory Asset Definition

A factory asset is a governed reusable capability package.

Examples:

```text
tenant-core
auth-core
rbac-core
audit-core
jobs-core
notifications-core
workflow-core
api-gateway-core
observability-core
ai-runtime-core
```

## Asset Anatomy

```mermaid
flowchart TB

    ASSET["Factory Asset"]

    ASSET --> ID["asset.yaml"]
    ASSET --> CONTRACT["contracts/"]
    ASSET --> MANIFEST["manifests/"]
    ASSET --> PROVIDERS["providers/"]
    ASSET --> MATERIALIZERS["materializers/"]
    ASSET --> OVERLAYS["overlays/"]
    ASSET --> TELEMETRY["telemetry/"]
    ASSET --> VERIFY["verification/"]
    ASSET --> RECIPES["recipes/"]
    ASSET --> UPGRADE["upgrade-policies/"]
    ASSET --> TEMPLATES["templates/"]
    ASSET --> PATCHES["patches/"]
```

## Asset Lifecycle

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

## Governance Rules

| Rule | Requirement |
|---|---|
| Asset versions are semantic | Major/minor/patch meaning must be enforced |
| Promoted versions are immutable | Change requires new version |
| Contracts are provider-independent | Providers implement contracts |
| Materializers are deterministic | Same inputs produce same outputs |
| Templates are asset-owned | No unmanaged global templates |
| Patches are governed | Reversible, replayable, lineage-tracked |
| Verification gates are required | Promotion requires evidence |

## MVP Asset Focus

| Priority | Asset |
|---:|---|
| 1 | tenant-core |
| 2 | auth-core |
| 3 | rbac-core |
| 4 | audit-core |
