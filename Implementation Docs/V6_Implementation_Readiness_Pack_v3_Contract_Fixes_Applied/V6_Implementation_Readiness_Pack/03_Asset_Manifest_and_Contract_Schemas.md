# 03 Asset, Manifest, and Contract Schemas

Document ID: IRP-SCAF-V6-SCHEMA  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

This document freezes the starter executable contracts used by the factory.

These schemas prevent implementation drift across:

- capability assets
- manifests
- contracts
- provider adapters
- materializers
- verification profiles
- telemetry contracts
- overlays
- blueprints

---

## 2. Standard Asset Filesystem

```text
factory-assets/
  auth-core/
    asset.yaml
    contracts/
      contract.yaml
    manifests/
      manifest.yaml
    providers/
      clerk.provider.yaml
      auth0.provider.yaml
    materializers/
      nextjs.materializer.yaml
      go.materializer.yaml
    overlays/
      base.yaml
      provider.clerk.yaml
      environment.production.yaml
      policy.default.yaml
    telemetry/
      telemetry.yaml
    verification/
      verification.yaml
    recipes/
      default.recipe.yaml
```

---

## 3. Required Starter Schemas

| File | Purpose |
|---|---|
| `asset.yaml` | Asset identity, version, lifecycle, boundaries |
| `manifest.yaml` | Dependencies, providers, overlays, composition metadata |
| `contract.yaml` | APIs, events, compatibility, provider expectations |
| `provider.yaml` | Provider implementation binding |
| `materializer.yaml` | Deterministic generation contract |
| `verification.yaml` | Gate definitions and blocking rules |
| `telemetry.yaml` | Event contract and required attributes |
| `blueprint.yaml` | Application composition intent |
| `overlay.yaml` | Overlay patch/config object |

---

## 4. Overlay Precedence

```text
base -> provider -> environment -> policy
```

Recursive overlays are forbidden in MVP.

---

## 5. Schema Change Rule

Any breaking schema change requires:

1. new schema version,
2. migration note,
3. compatibility statement,
4. update to traceability matrix,
5. ADR if it changes architecture behavior.
