# SRD and TSD Alignment Assessment for the SaaS Factory

## Executive summary

The short version is this: the SRD and TSD are **conceptually aligned**, but they are **not yet fully aligned as a requirements-to-implementation baseline**. They clearly share the same intended system shape: a single factory kernel, deterministic assembly, governed AI behavior, domain profiles, verification-first execution, rollback safety, and controlled promotion. That core picture is consistent across the SRD, the TSD, the CONOPS, the Innovation Lab architecture, and the diagram set. fileciteturn0file8 fileciteturn0file10 fileciteturn0file9 fileciteturn0file3 fileciteturn0file4

The problem is **traceability quality and implementation depth**. When I compared the SRD requirement set to the TSD section-level `Maps To` entries, the TSD explicitly covers **90 of 142 SRD requirements**, or about **63.4%**. Coverage is strong in **AI governance, domain profiles, innovation lab, verification, security, telemetry, registry/state, and upgrade/rollback**. Coverage is weak in **general requirements, architecture requirements, component requirements, operator surfaces, non-functional requirements, and several kernel requirements**. In other words: the TSD is good at describing the core engines and governance model, but weak at formally carrying all the SRD obligations through into technical implementation. fileciteturn0file8 fileciteturn0file10

There is also an internal TSD problem: the **front traceability table is stale and partially wrong**. It lists only five TSD IDs, omits most of the actual TSD sections that appear later in the document, and gives kernel mappings that do not match the body sections. That is not a cosmetic issue; it weakens the document’s credibility as a traceable engineering artifact. fileciteturn0file10

My fair opinion is that these files are **good architecture drafts** but **not yet a clean systems-engineering baseline**. If you asked whether they are “well aligned,” I would say: **they are well aligned in intent, moderately aligned in structure, and under-aligned in formal traceability and implementation specificity**. The direction is right. The discipline is not finished. fileciteturn0file8 fileciteturn0file10

## Source basis and method

Primary sources used for the assessment were the SRD and the TSD. I also used the CONOPS, the Innovation Lab governance architecture, and the corrected diagram guide as context because the TSD explicitly says it derives from those materials. I used the SRD as the source of required behavior and the TSD as the source of intended implementation mapping. fileciteturn0file8 fileciteturn0file10 fileciteturn0file9 fileciteturn0file3 fileciteturn0file4

One workspace note: the requested filename `saas_factory_tsd.md` was not present. The TSD sources actually available were `SaaS_Factory_TSD.md` and `Pasted markdown.md`. I treated `SaaS_Factory_TSD.md` as the authoritative TSD and used the pasted markdown as a corroborating duplicate.

The assessment method was simple and strict. I compared every SRD requirement ID against the TSD’s section-level `Maps To` blocks, then checked whether the actual technical content in the TSD really supports the mapped requirement or is only naming the category without enough implementation detail. I also checked the TSD against the CONOPS and the architecture diagrams where those documents clearly define lifecycle steps or architectural control points that the TSD ought to carry forward. fileciteturn0file8 fileciteturn0file10 fileciteturn0file9 fileciteturn0file3 fileciteturn0file4

## Traceability findings

The coverage picture is lopsided. The TSD is strongest where it can describe a bounded subsystem in one section. It is weakest where the SRD expects cross-cutting behavior, explicit interface contracts, operator-surface behavior, or non-functional requirements. That pattern is visible both in the coverage counts and in the content depth of the mapped sections. fileciteturn0file8 fileciteturn0file10

```mermaid
flowchart LR
    SRD["SRD Requirements: 142"] --> Covered["Explicitly mapped in TSD: 90"]
    SRD --> Missing["Not explicitly mapped in TSD: 52"]

    Covered --> Strong["Strong coverage:
    LAB, DOM, AGT, VER, SEC, TEL, UPG, DAT"]

    Missing --> Weak["Weak coverage:
    GEN, ARC, CMP, UI, NFR, parts of KRN"]
```

The matrix below was derived from the SRD requirement tables and the TSD section-level `Maps To` blocks in the body, not just the TSD’s front summary table. That distinction matters because the front table is incomplete and inconsistent with the rest of the document. fileciteturn0file8 fileciteturn0file10

| SRD ID(s) | TSD Mapping | Status | Note |
|---|---|---|---|
| SRD-GEN-001..005, 007..010 | — | Missing | No explicit TSD mapping |
| SRD-GEN-006 | TSD-UI-001 | Covered | CLI only |
| SRD-ARC-001 | TSD-KRN-001 | Covered | Single-kernel architecture |
| SRD-ARC-002..010 | — | Missing | No explicit TSD mapping |
| SRD-KRN-001..002 | TSD-KRN-001 | Covered | Blueprint and validation |
| SRD-KRN-003 | TSD-KRN-002 | Covered | Composition |
| SRD-KRN-004, 010 | TSD-KRN-003 | Covered | Scaffold and dry-run |
| SRD-KRN-005..009, 011..012 | — | Missing | Verification, promotion, history, rollback, plan/apply, graph rejection not explicitly specified as kernel services |
| SRD-LAB-001..010 | TSD-LAB-001 | Covered | Lifecycle and promotion gates |
| SRD-CMP-001..005, 007..010 | — | Missing | Contracts, boundaries, versioning, provider abstraction, telemetry, upgrade, rollback not explicitly specified |
| SRD-CMP-006 | TSD-KRN-002 | Covered | Dependency declaration |
| SRD-DOM-001..010 | TSD-DOM-001 | Covered | Broad but shallow |
| SRD-AGT-001..006, 009..010 | TSD-AGT-001 | Covered | Broad constraints and flow |
| SRD-AGT-007..008 | TSD-AGT-001 + TSD-AGT-002 | Many-to-one | Architectural memory and anti-pattern overlap |
| SRD-VER-001, 003..009 | TSD-VER-001 | Covered | Verification types |
| SRD-VER-002 | TSD-KRN-002 + TSD-VER-001 | Many-to-one | Dependency verification split across composition and verification |
| SRD-VER-010 | TSD-VER-001 + TSD-VER-002 | Many-to-one | Hardness execution split across two sections |
| SRD-SEC-002..010 | TSD-VER-001 + TSD-SEC-001 | Many-to-one | Verification vs security-layer overlap |
| SRD-SEC-001 | TSD-VER-001 + TSD-VER-002 + TSD-SEC-001 | Many-to-one | SSDF split across verification, hardness, and security |
| SRD-TEL-001..010 | TSD-TEL-001 | Covered | Broad but shallow |
| SRD-UI-001 | TSD-UI-001 | Covered | CLI |
| SRD-UI-002..010 | — | Missing | Web, MCP, shared-kernel UX, history, diff, snapshots, results, rollback, promotion not specified |
| SRD-UPG-001..002, 004..010 | TSD-UPG-001 | Covered | Upgrade and rollback |
| SRD-UPG-003 | TSD-KRN-003 + TSD-UPG-001 | Many-to-one | Dry-run upgrade split across scaffold and upgrade |
| SRD-DAT-001..010 | TSD-DAT-001 | Covered | Broad but shallow |
| SRD-NFR-001..009 | — | Missing | Determinism, replayability, scalability, extensibility, maintainability, observability, recoverability, modular deployment, compatibility not explicitly specified |
| SRD-NFR-010 | TSD-VER-002 | Covered | Audit integrity via hardness profile |

A second pattern is category imbalance. By explicit mapping, **AGT, DAT, DOM, LAB, SEC, TEL, UPG, and VER** are fully covered; **KRN** is only partially covered; **GEN, ARC, CMP, UI, and NFR** are mostly uncovered. That means the TSD is strongest in subsystem narratives and weakest in system-level completeness. fileciteturn0file8 fileciteturn0file10

The TSD’s own traceability apparatus also needs repair. The front traceability model lists only five rows, omits later sections such as `TSD-KRN-003`, `TSD-VER-002`, `TSD-LAB-001`, `TSD-AGT-002`, `TSD-DAT-001`, `TSD-TEL-001`, `TSD-UPG-001`, `TSD-SEC-001`, and `TSD-UI-001`, and gives different mappings for `TSD-KRN-001` and `TSD-KRN-002` than the mappings stated in the body sections themselves. That is a direct self-inconsistency inside the TSD. fileciteturn0file10

One SRD-side issue is worth calling out too: the requirement category list includes `SRD-OPS`, but the document never defines an `SRD-OPS` requirement block. Operations concerns are spread across kernel, UI, telemetry, data, and upgrade sections instead. That does not break the SRD, but it does mean the requirements taxonomy is broader than the actual requirement set. fileciteturn0file8

## Domain assessment

The table below compares the key domains the user asked for. The assessment is based on the SRD requirements, the TSD section content, and—where relevant—the lifecycle and control points stated in the CONOPS, the Innovation Lab architecture, and the diagram guide. fileciteturn0file8 fileciteturn0file10 fileciteturn0file9 fileciteturn0file3 fileciteturn0file4

| Domain | Consistencies | Inconsistencies | Risk | Recommended remediation |
|---|---|---|---|---|
| Kernel | Single-kernel concept is present; topology includes Blueprint, Composition, Scaffold, Verification, Promotion, Snapshot Manager. | Missing explicit technical specs for promotion, operation history, operation records, rollback as kernel-owned services; plan/apply semantics and invalid-graph rejection are not carried through as kernel requirements. | High | Add dedicated kernel sections for `ValidateBlueprint`, `PromotionEngine`, `OperationRecorder`, `RunHistory`, and `RollbackService`; remap all `SRD-KRN-*`. |
| Blueprint | TSD captures normalization, validation, stack resolution, domain version pinning, and verification-profile binding. | CONOPS expects `CreateBlueprint` and `ValidateBlueprint` as separate lifecycle services, but the TSD collapses validation into the blueprint section rather than specifying a distinct validation service. | Medium | Split blueprint creation from blueprint validation, and add explicit input/output/report artifacts for validation. |
| Composition | Deterministic planning, cycle detection, semantic-version compatibility, and provider conflict validation are consistent with the SRD. | Component manifest, contract, provider abstraction, and extension-point behavior are not technically specified even though composition depends on them. | Medium | Add a Component/Manifest spec or ICD covering contracts, providers, manifests, extension points, and dependency schemas. |
| Scaffold | Dry-run/apply behavior is explicit; generated artifacts are listed; pre-apply validation is present. | Scaffold is under-specified as a rollback-sensitive step: snapshot behavior, parity between planned and applied changes, and operation-record generation are implied but not technically defined here. | Medium | Add snapshot contract, scaffold report schema, planned-vs-applied diff schema, and recovery behavior. |
| Verification | Strong conceptual alignment: contract, security, dependency, telemetry, deployment, upgrade, rollback, and hardness profiles are all recognized. | `Scaffold verification` and `domain profile verification` are mapped by requirement but not named as first-class technical subtypes; evidence model and waiver model are absent. | Medium | Add explicit verification subtype taxonomy, evidence schema, standards traceability, and waiver handling. |
| Registry | TSD has collections for components, products, runs, snapshots, and verification evidence. | Promotion history, rollback history, immutable IDs, replay rules, lineage tracking, and state-recovery mechanics are not technically specified. | Medium | Extend the registry model with `operations`, `promotions`, `rollbacks`, immutable identifiers, lineage keys, and replay/state-recovery rules. |
| Telemetry | TSD includes lifecycle, verification, upgrade, rollback, and agent-activity categories plus a structured event example. | No retention policy, no explicit OpenTelemetry semantic mapping, and no mandatory attribute set for actor, surface, dry-run, or approval. | Medium | Define telemetry schemas, required attributes, OTel mapping, retention policy, and event naming rules. |
| Upgrade | The TSD and CONOPS both model upgrades as plan → snapshot → apply → verify → rollback. | The CONOPS upgrade concept includes dry-run and promotion explicitly; the TSD upgrade section omits promotion and does not spell out compatibility and migration validation in technical terms. | Medium | Expand upgrade spec to include dry-run stage, compatibility checks, migration contracts, promotion gating, and rollback evidence. |
| Security | Security is clearly verification-driven; hardness profiles include encryption, audit logging, tenant isolation, and signed records. | Security implementation depth is thin: secret management, encrypted registry storage, signed promotion, operator authorization, and policy enforcement points are not technically defined. | High | Add a fuller security spec covering authz flow, secret management, storage encryption, signing, tenant-isolation validation, and policy checkpoints. |
| CLI and operator surfaces | CLI behavior is defined; topology shows CLI, Web, and MCP all calling the same API. | Only CLI has a real TSD section. Web control plane, MCP, history, diff, snapshot visibility, rollback actions, and promotion UI requirements from the SRD are missing as technical specs. | High | Add Web and MCP TSD sections plus shared API/read-model specs for history, diffs, snapshots, verification results, rollback, and promotion. |
| AI governance | This is one of the best-aligned areas: no direct filesystem/git/registry/promotion mutation, plus plan → verify → approve → apply and architectural memory/anti-pattern support. | Bounded execution policy and deterministic replay are asserted but not technically specified; auditable event model is implied, not defined. | Medium | Add agent policy schema, approval record schema, execution budget model, and deterministic replay input/output recording. |
| Domain profiles | Strong match on vertical specialization, version pinning, compliance, validation, and telemetry specialization. | Provider overrides and migration rules are required in the SRD but not technically described in the TSD. | Medium | Add provider-override precedence rules, migration-rule schema, and domain-verification bindings. |
| Innovation Lab | Lifecycle states and promotion gates align well with the SRD and the governance architecture. | The TSD treats the lab mostly as a lifecycle narrative; it does not technically define the lab artifact set or the isolation mechanism between experimental and promoted assets. | Medium | Specify lab artifact schemas, state model, catalog promotion rules, and hard isolation boundaries between experimental and promoted assets. |

Two domain-level judgments matter most. First, **AI governance, domain profiles, innovation lab, verification, telemetry, and upgrade** are directionally strong. Second, **kernel completeness, operator surfaces, security specificity, and component technical contracts** are the main weak spots. That is why the current document set feels coherent architecturally but not yet implementation-complete. fileciteturn0file8 fileciteturn0file10 fileciteturn0file9 fileciteturn0file3 fileciteturn0file4

## Unstated assumptions

Both documents assume quite a lot that is not yet formally specified. None of these assumptions are unreasonable, but several are dangerous if they stay implicit. The table below captures the most important ones. The assumptions were inferred from the SRD/TSD language and from the supporting lifecycle and architecture materials. fileciteturn0file8 fileciteturn0file10 fileciteturn0file9 fileciteturn0file3 fileciteturn0file4

| Unstated assumption | Why it appears to be assumed | Risk if false |
|---|---|---|
| A durable, authoritative registry exists | Both SRD and TSD treat registry/state/history as a source of truth but do not define consistency or transaction rules | Rollback, promotion, and replay become unreliable |
| Snapshotting is atomic across product and state mutations | Upgrade, rollback, and scaffold safety all depend on clean restore points | Partial restores and state drift |
| Component contracts/manifests already exist or are imminent | Composition depends on catalogs, providers, dependencies, and contracts, but the TSD does not define those artifacts | Composition cannot be implemented deterministically |
| Version compatibility has a stable formal scheme | Composition and upgrades assume semantic compatibility decisions | Upgrade planning becomes ad hoc |
| Web and MCP will be thin adapters over the same kernel API | The topology says so, but no interface contract is defined | Surface drift and hidden execution paths |
| Operation records can support full audit and replay | SRD requires auditable history and replay, but the TSD does not define an operation-record schema | Weak traceability and weak replay evidence |
| Human approval authority is enforceable | AI governance and promotion assume approval gates exist and are role-bound | Approval flows become ceremonial rather than controlling |
| Hardness profiles can dynamically load real gates | TSD-VER-002 assumes dynamic gate loading and environment constraints | Verification engine design may be larger than currently implied |
| Architectural memory is curated and machine-readable | AI governance assumes purpose, invariants, and anti-patterns are available to inject | Agent governance quality collapses without it |
| Future runtime families can fit the same kernel pattern | The SRD requires future runtime families, but no abstraction boundary is specified | Early design decisions may overfit web SaaS only |

## Prioritized actions

The actions below are the fastest way to turn these drafts into a usable engineering baseline. They are ordered by value, not by ease. The effort estimates are relative: **S** for small, **M** for medium, **L** for large. These priorities follow directly from the largest identified traceability and implementation gaps. fileciteturn0file8 fileciteturn0file10 fileciteturn0file9 fileciteturn0file3 fileciteturn0file4

| Priority | Action | Why this matters now | Effort | Suggested owner |
|---|---|---|---|---|
| 1 | Repair the TSD traceability model and add a requirement-by-requirement appendix | The current front traceability table is incomplete and partly wrong; this undermines the whole SRD↔TSD chain | S | Systems architect |
| 2 | Add missing kernel service specs for validation, promotion, operation records, history, rollback ownership, and graph rejection | Most of the uncovered kernel requirements live here | M | Platform architect |
| 3 | Write explicit operator-surface specs for Web and MCP, not just CLI | UI-002..010 are currently the biggest missing cluster after cross-cutting categories | M | Platform/API lead |
| 4 | Create a component/manifest/interface specification | The SRD component requirements are largely unmapped, but composition and innovation lab both depend on them | L | Component architecture lead |
| 5 | Expand registry and operation-record schemas | DAT coverage is broad on paper but shallow in implementation detail | M | Data/platform lead |
| 6 | Strengthen security technical design | Security is mapped broadly but under-specified where it matters most: authz, secrets, encryption, signing, tenant isolation | M | Security architect |
| 7 | Add non-functional requirement mappings and measurable technical constraints | Determinism, replayability, maintainability, observability, recoverability, and compatibility must become testable design constraints | M | Chief architect or systems engineer |
| 8 | Tighten verification into an evidence model with waivers, domain/scaffold checks, and promotion gate artifacts | This turns “verification-first” from a slogan into a controlled release mechanism | M | Verification lead / QA architect |

The blunt but fair conclusion is this: **the architecture is good enough to keep, but the specification set is not yet disciplined enough to govern implementation without drift**. Keep the direction. Fix the traceability, operator surfaces, kernel completeness, component specs, and security detail before treating the TSD as implementation-ready. fileciteturn0file8 fileciteturn0file10