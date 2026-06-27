# 08 MVP Implementation Roadmap

Document ID: IRP-SCAF-V6-ROADMAP  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. MVP Goal

Prove reusable capability composition using deterministic executable assets.

The MVP is validated when:

1. Three reusable assets exist.
2. Two generated applications share the same assets.
3. Provider swapping works.
4. Deterministic generation is proven.
5. Upgrade and rollback can be demonstrated.
6. Operation lineage is queryable.

---

## 2. MVP Capability Cut Line

### Build First

| Priority | Capability |
|---:|---|
| 1 | `tenant-core` |
| 2 | `auth-core` |
| 3 | `rbac-core` |
| 4 | `audit-core` |

### Build Next

| Priority | Capability |
|---:|---|
| 5 | `jobs-core` |
| 6 | `notifications-core` |
| 7 | `workflow-core` |
| 8 | `api-gateway-core` |

### Defer

| Capability | Reason |
|---|---|
| Multi-region runtime | Too early |
| Service mesh | Too much runtime complexity |
| Advanced AI orchestration | Requires stable kernel first |
| Full marketplace/plugin platform | Requires promoted asset model first |

---

## 3. Phases

### Phase 0 - Freeze Contracts

Deliverables:
- schemas accepted
- ADRs accepted
- kernel API accepted
- operation record accepted
- DB schema accepted

Exit Criteria:
- no implementation ambiguity on asset structure or kernel sequence

### Phase 1 - Kernel Skeleton

Deliverables:
- manifest loader
- schema validator
- operation recorder
- dependency resolver
- provider binder

Exit Criteria:
- can load `tenant-core` and `auth-core`
- can produce operation records

### Phase 2 - Deterministic Generation

Deliverables:
- overlay engine
- materializer executor
- generated artifact lineage
- two simple materializers

Exit Criteria:
- same input produces same output hash

### Phase 3 - Verification

Deliverables:
- verification gate runner
- evidence persistence
- blocking gate behavior
- provider compatibility gate

Exit Criteria:
- failed contract blocks generation
- failed provider compatibility blocks generation

### Phase 4 - Reusable App Generation

Deliverables:
- generated app A
- generated app B
- shared assets reused
- provider swap demo

Exit Criteria:
- two generated apps share same assets
- provider change from local-auth to clerk/auth0 changes only provider binding and generated outputs

### Phase 5 - Upgrade and Rollback

Deliverables:
- asset version bump
- upgrade plan
- snapshot before mutation
- rollback demo
- upgrade lineage query

Exit Criteria:
- upgrade succeeds without asset rewrite
- rollback restores prior generated state

---

## 4. Runtime Operations Integration

Runtime Operations capabilities are not ignored.

They are sequenced later:

| Runtime Area | MVP Status |
|---|---|
| Deployment orchestrator | Stub |
| Observability | Basic structured events |
| Secrets manager | Interface only |
| Policy engine | Minimal policy checks |
| Tenant operations | Generated app concern |
| Reliability/SLO | Deferred |

---

## 5. Implementation Warning

Do not build the full runtime city before the factory can generate one reliable building.
