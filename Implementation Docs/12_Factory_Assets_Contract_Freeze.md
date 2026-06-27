# 12 Factory Assets Contract Freeze
## V6 Implementation Readiness Addendum

Document ID: IRP-SCAF-V6-ASSET-FREEZE  
Version: 1.0.0  
Status: Contract Freeze Candidate  
Applies To: V6 Implementation Readiness Pack

---

# 1. Purpose

This document freezes the minimum factory asset model before production implementation begins.

The SaaS Capability Asset Factory shall manufacture governed reusable capability assets.

Generated applications are compositions of those assets.

The factory asset is therefore the primary engineering product.

---

# 2. Factory Asset Definition

A Factory Asset is the smallest governed reusable capability package inside the factory ecosystem.

Examples:

```text
tenant-core
auth-core
rbac-core
audit-core
jobs-core
notifications-core
workflow-engine
api-gateway-core
observability-core
ai-runtime-core
```

A factory asset is NOT merely a folder of templates.

A factory asset is a governed capability package containing contracts, manifests, provider adapters, materializers, verification profiles, telemetry contracts, upgrade policies, and composition recipes.

---

# 3. Required Asset Anatomy

Every promoted factory asset shall contain:

```text
factory-assets/
  <asset-id>/
    asset.yaml
    contracts/
      contract.yaml
    manifests/
      manifest.yaml
    providers/
      <provider>.provider.yaml
    materializers/
      <runtime>.materializer.yaml
    overlays/
      base.yaml
      provider.<provider>.yaml
      environment.<environment>.yaml
      policy.<policy>.yaml
    telemetry/
      telemetry.yaml
    verification/
      verification.yaml
    recipes/
      default.recipe.yaml
    upgrade-policies/
      upgrade.yaml
    templates/
      ...
    patches/
      ...
```

---

# 4. Asset Contract Responsibilities

| Asset Part | Responsibility |
|---|---|
| `asset.yaml` | Identity, version, lifecycle, ownership, boundaries |
| `contracts/` | APIs, events, provider expectations, compatibility rules |
| `manifests/` | Dependencies, provider bindings, overlays, composition metadata |
| `providers/` | Provider implementations of contracts |
| `materializers/` | Deterministic generation contracts |
| `overlays/` | Base/provider/environment/policy configuration |
| `telemetry/` | Structured events, metrics, trace requirements |
| `verification/` | Gate definitions and evidence expectations |
| `recipes/` | Composition behavior and assembly instructions |
| `upgrade-policies/` | SemVer, migrations, rollback, deprecation |
| `templates/` | Governed runtime templates owned by the asset |
| `patches/` | Reversible upgrade-safe patch operations |

---

# 5. Asset Lifecycle

```text
Idea
-> Experimental
-> Candidate
-> Verified
-> Promoted
-> Deprecated
```

## 5.1 Experimental

Used inside Innovation Lab.

Allowed:
- incomplete providers
- prototype materializers
- exploratory contracts

Not allowed:
- production composition
- catalog promotion
- silent reuse by generated apps

## 5.2 Candidate

Asset has a proposed contract and manifest.

Required:
- schema validation
- dependency declaration
- provider expectation declaration
- verification profile draft

## 5.3 Verified

Asset passed required gates.

Required:
- contract integrity
- provider compatibility
- dependency safety
- deterministic generation
- lineage completeness

## 5.4 Promoted

Asset is available for governed composition.

Required:
- immutable version
- promotion record
- verification evidence
- compatibility metadata
- package or Git tag

## 5.5 Deprecated

Asset remains traceable but should not be selected for new compositions.

Required:
- deprecation policy
- migration path
- replacement guidance

---

# 6. Minimum MVP Assets

The MVP shall start with these assets:

| Priority | Asset | MVP Purpose |
|---:|---|---|
| 1 | `tenant-core` | Tenant identity and isolation foundation |
| 2 | `auth-core` | Authentication provider abstraction |
| 3 | `rbac-core` | Roles, permissions, memberships |
| 4 | `audit-core` | Operation and security audit events |

Next assets:

| Priority | Asset | Purpose |
|---:|---|---|
| 5 | `jobs-core` | Background execution |
| 6 | `notifications-core` | Email/webhook/notification events |
| 7 | `workflow-core` | Approval and long-running orchestration |
| 8 | `api-gateway-core` | API key, rate limit, webhook gateway |

---

# 7. Contract Freeze Requirements

Before coding the factory kernel, the following must be frozen:

| Contract | Required? | Freeze Status |
|---|---:|---|
| `asset.yaml` schema | Yes | Pending Review |
| `contract.yaml` schema | Yes | Pending Review |
| `manifest.yaml` schema | Yes | Pending Review |
| `provider.yaml` schema | Yes | Pending Review |
| `materializer.yaml` schema | Yes | Pending Review |
| `overlay.yaml` schema | Yes | Pending Review |
| `verification.yaml` schema | Yes | Pending Review |
| `telemetry.yaml` schema | Yes | Pending Review |
| `upgrade.yaml` schema | Yes | Pending Review |
| `recipe.yaml` schema | Yes | Pending Review |
| template ownership rules | Yes | Pending Review |
| patch governance rules | Yes | Pending Review |

---

# 8. Deterministic Materializer Rules

Materializers shall:

- consume declared inputs only
- generate deterministic outputs
- emit lineage metadata
- emit telemetry events
- preserve input/output hashes
- support replay-safe execution
- support rollback-safe generation

Materializers shall NOT:

- mutate runtime systems directly
- bypass overlays
- access undeclared secrets
- depend on wall-clock time without controlled seed
- depend on uncontrolled network calls
- create unmanaged environment forks

---

# 9. Overlay Governance Rules

Overlay order is frozen as:

```text
base -> provider -> environment -> policy
```

Rules:

| Rule | Requirement |
|---|---|
| OVR-001 | Recursive overlays are forbidden in MVP |
| OVR-002 | Runtime overlay mutation is forbidden |
| OVR-003 | Overlay conflicts fail closed |
| OVR-004 | Effective overlay output must be recorded |
| OVR-005 | Overlay hash must be included in operation lineage |

---

# 10. Template Governance Rules

Templates shall define:

```yaml
template:
  id: auth-login-page
  owner: auth-core
  version: 1.0.0
  providers:
    - clerk
    - auth0
  supportedEnvironments:
    - development
    - production
  semverCompatibility:
    min: 1.0.0
    maxExclusive: 2.0.0
```

Templates shall not exist as unmanaged freeform artifacts.

---

# 11. Patch Governance Rules

Patches shall support:

- reversibility
- deterministic replay
- immutable history
- diff visibility
- upgrade compatibility
- rollback compatibility
- lineage tracking

Patch records shall be stored as operational lineage.

Patch definitions may live as files.

Patch executions belong in the database.

---

# 12. Verification Freeze

The MVP blocking gates are frozen as:

| Gate | Blocking | Purpose |
|---|---:|---|
| schema-validation | Yes | Validate asset structures |
| contract-integrity | Yes | Validate API/event/provider expectations |
| provider-compatibility | Yes | Validate provider implements contract |
| dependency-safety | Yes | Validate graph and versions |
| overlay-determinism | Yes | Validate overlay order and conflicts |
| deterministic-generation | Yes | Validate reproducible output |
| lineage-completeness | Yes | Validate operation/artifact lineage |
| upgrade-safety | Yes | Validate compatibility and migration |
| rollback-safety | Yes | Validate recovery path |

Non-blocking MVP gates:

| Gate | Blocking | Purpose |
|---|---:|---|
| telemetry-contract | No | Validate telemetry completeness |
| runtime-smoke | No | Optional generated app check |

---

# 13. Asset Promotion Requirements

An asset can be promoted only if:

1. asset schema is valid,
2. contract schema is valid,
3. manifest schema is valid,
4. provider compatibility is verified,
5. materializer deterministic check passes,
6. dependency safety check passes,
7. verification evidence exists,
8. operation record exists,
9. promotion record is created,
10. asset version is immutable after promotion.

---

# 14. Rejection and Rollback

Experimental/candidate assets may be rejected.

Promoted assets shall not be deleted to hide history.

Instead:

- mark deprecated,
- publish replacement,
- preserve lineage,
- preserve verification evidence,
- preserve migration guidance.

Rollback of generated applications shall reference:

- previous operation ID,
- snapshot ID,
- asset versions,
- provider bindings,
- overlay hash,
- materializer output hash.

---

# 15. Review Questions Before Coding

| Question | Required Answer |
|---|---|
| What is the smallest valid asset? | Must be defined by `asset.yaml` + `manifest.yaml` + `contract.yaml` |
| Can an asset be used without a provider? | Only if provider is not applicable or local/default provider exists |
| Can a materializer generate arbitrary code? | No. It generates governed artifacts from declared inputs |
| Can templates live outside assets? | No, not for governed MVP assets |
| Can DB records override file definitions? | No. DB stores derived operational intelligence |
| Can failed verification be waived? | Blocking gates cannot be waived in MVP |
| Can AI promote assets? | No. AI can propose; kernel + verification + approval controls promotion |
| Can promoted asset versions mutate? | No. New version required |

---

# 16. Final Asset Principle

```text
Factory assets are governed capability packages.
Materializers make them executable.
Verification makes them trustworthy.
Lineage makes them explainable.
Promotion makes them reusable.
```
