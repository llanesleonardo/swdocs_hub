# 12 Factory Assets Contract Freeze
## V6 Implementation Readiness Addendum

Document ID: IRP-SCAF-V6-ASSET-FREEZE  
Version: 1.1.0  
Status: Implementation Baseline Candidate  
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

A factory asset is a governed capability package containing contracts, manifests, provider adapters, materializers, verification profiles, telemetry contracts, upgrade policies, templates, patches, and composition recipes.

---

# 3. Asset Maturity Levels

The required asset anatomy depends on asset maturity.

| Asset Level | Required Minimum | Allowed Use |
|---|---|---|
| Experimental | `asset.yaml`, draft `contracts/contract.yaml`, draft `manifests/manifest.yaml` | Innovation Lab only |
| Candidate | Experimental minimum plus provider expectations and verification draft | Candidate verification |
| Verified | Candidate plus provider, materializer, telemetry, verification, lineage evidence | Controlled composition testing |
| Promoted | Verified plus promotion record, immutable version, upgrade policy, package/Git tag | Governed reuse by generated applications |

This removes ambiguity between:

```text
smallest valid asset
```

and:

```text
promoted production-ready asset
```

---

# 4. Required Promoted Asset Anatomy

Every promoted factory asset shall contain or explicitly mark as `notApplicable`:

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
      template.yaml
      ...
    patches/
      patch.yaml
      ...
```

If an artifact family does not apply, `asset.yaml` shall declare it:

```yaml
optionalArtifacts:
  patches: notApplicable
  templates: required
  upgradePolicies: required
```

---

# 5. Asset Contract Responsibilities

| Asset Part | Responsibility |
|---|---|
| `asset.yaml` | Identity, version, lifecycle, ownership, boundaries, artifact index |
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
| `patches/` | Reversible upgrade-safe patch definitions |

---

# 6. Asset Lifecycle

```text
Idea
-> Experimental
-> Candidate
-> Verified
-> Promoted
-> Deprecated
```

## 6.1 Experimental

Used inside Innovation Lab.

Allowed:
- incomplete providers
- prototype materializers
- exploratory contracts

Not allowed:
- production composition
- catalog promotion
- silent reuse by generated apps

## 6.2 Candidate

Asset has a proposed contract and manifest.

Required:
- schema validation
- dependency declaration
- provider expectation declaration
- verification profile draft

## 6.3 Verified

Asset passed required gates.

Required:
- contract integrity
- provider compatibility
- dependency safety
- deterministic generation
- lineage completeness

## 6.4 Promoted

Asset is available for governed composition.

Required:
- immutable version
- promotion record
- verification evidence
- compatibility metadata
- package or Git tag

## 6.5 Deprecated

Asset remains traceable but should not be selected for new compositions.

Required:
- deprecation policy
- migration path
- replacement guidance

---

# 7. Minimum MVP Assets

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

# 8. Contract Freeze Requirements

Before coding the factory kernel, the following must be frozen:

| Contract | Required? | Freeze Status |
|---|---:|---|
| `asset.yaml` schema | Yes | Accepted Candidate |
| `contract.yaml` schema | Yes | Accepted Candidate |
| `manifest.yaml` schema | Yes | Accepted Candidate |
| `provider.yaml` schema | Yes | Accepted Candidate |
| `materializer.yaml` schema | Yes | Accepted Candidate |
| `overlay.yaml` schema | Yes | Accepted Candidate |
| `verification.yaml` schema | Yes | Accepted Candidate |
| `telemetry.yaml` schema | Yes | Accepted Candidate |
| `upgrade.yaml` schema | Yes | Accepted Candidate |
| `recipe.yaml` schema | Yes | Accepted Candidate |
| `template.yaml` schema | Yes | Added in v1.1 |
| `patch.yaml` schema | Yes | Added in v1.1 |
| template ownership rules | Yes | Added in v1.1 |
| patch governance rules | Yes | Added in v1.1 |

---

# 9. Deterministic Materializer Rules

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

# 10. Overlay Governance Rules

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

# 11. Template Governance

Templates are governed capability artifacts.

They shall not exist as unmanaged freeform artifacts.

## 11.1 Template Ownership

Every template shall declare:

- template ID,
- owning asset,
- version,
- supported providers,
- supported runtimes,
- supported environments,
- semantic version compatibility,
- generated output paths,
- required inputs.

## 11.2 Template Storage

Template definitions belong in Git/files.

Template usage records belong in DB.

Generated template outputs belong in generated repositories or object storage.

## 11.3 Template Schema

See:

```text
schemas/template.yaml
```

---

# 12. Patch Governance

Patches are governed, reversible change definitions.

Patch definitions belong in files.

Patch executions belong in the database.

Patch evidence/diffs belong in object storage.

## 12.1 Patch Requirements

Patches shall support:

- reversibility,
- deterministic replay,
- immutable history,
- diff visibility,
- upgrade compatibility,
- rollback compatibility,
- lineage tracking.

## 12.2 Patch Schema

See:

```text
schemas/patch.yaml
```

---

# 13. Verification Freeze

The MVP blocking gates are frozen as:

| Gate | Blocking | Purpose |
|---|---:|---|
| schema-validation | Yes | Validate asset structures |
| contract-integrity | Yes | Validate API/event/provider expectations |
| provider-compatibility | Yes | Validate provider implements contract |
| secret-resolution | Yes | Validate declared secrets/config keys are resolvable without exposing values |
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

# 14. Asset Promotion Requirements

An asset can be promoted only if:

1. asset schema is valid,
2. contract schema is valid,
3. manifest schema is valid,
4. provider compatibility is verified,
5. secret resolution is verified where secrets/config are declared,
6. materializer deterministic check passes,
7. dependency safety check passes,
8. verification evidence exists,
9. operation record exists,
10. promotion record is created,
11. asset version is immutable after promotion.

---

# 15. Rejection and Rollback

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

# 16. Review Questions Before Coding

| Question | Required Answer |
|---|---|
| What is the smallest valid asset? | Experimental: `asset.yaml` + draft `contract.yaml` + draft `manifest.yaml` |
| What is the smallest promoted asset? | Verified/promoted package with required or explicitly notApplicable artifact families |
| Can an asset be used without a provider? | Only if provider is not applicable or local/default provider exists |
| Can a materializer generate arbitrary code? | No. It generates governed artifacts from declared inputs |
| Can templates live outside assets? | No, not for governed MVP assets |
| Can DB records override file definitions? | No. DB stores derived operational intelligence |
| Can failed verification be waived? | Blocking gates cannot be waived in MVP |
| Can AI promote assets? | No. AI can propose; kernel + verification + approval controls promotion |
| Can promoted asset versions mutate? | No. New version required |

---

# 17. Final Asset Principle

```text
Factory assets are governed capability packages.
Materializers make them executable.
Templates make them repeatable.
Patches make them evolvable.
Verification makes them trustworthy.
Lineage makes them explainable.
Promotion makes them reusable.
```
