# System Requirements Document (SRD) — Unified SaaS Capability Asset Factory V6

**Document ID:** SRD-SCAF-006  
**Version:** 6.0.0  
**Status:** Draft Baseline Candidate  
**Parent CONOPS:** CONOPS-SCAF-006

---

# 1. Purpose

This SRD defines the complete V6 requirements baseline for the Unified SaaS Capability Asset Factory.

It preserves and merges the previous CLI-first SaaS Factory, SaaS Capability Asset Factory, Factory Asset Architecture V3, Governance V4, Hybrid Operational Intelligence V5, Innovation Lab, missing platform component, and alignment review requirements into one canonical requirement structure.

---

# 2. Source Documents Incorporated

| Document | File | V6 Use |
| --- | --- | --- |
| CONOPS-SF-001 | saas_factory_conops_vmodel.html | CLI-first V-Model CONOPS: single kernel, operator surfaces, Innovation Lab, AI governance, domain profiles, verification, snapshot rollback. |
| SRD-SF-001 | saas_factory_srd.html | Original CLI-first SaaS Factory SRD with 142 system requirements. |
| TSD-SF-001 | SaaS_Factory_TSD.html | Original CLI-first SaaS Factory TSD with kernel, blueprint, composition, scaffold, verification, lab, domain, AI, telemetry, upgrade, security, CLI. |
| CONOPS-SCAF-002 | UPDATED_SaaS_Capability_Factory_CONOPS.html | Component-centric product-line operating system CONOPS. |
| SRD-SCAF-002 | UPDATED_SaaS_Capability_Factory_SRD.html | Reusable SaaS capability asset SRD: package-centric capabilities, API, events, workflow, AI, observability. |
| TSD-SCAF-002 | UPDATED_SaaS_Capability_Factory_TSD.html | SaaS capability asset factory TSD: package engine, capability assets, API/event/workflow/observability/AI platforms. |
| CONOPS-SCAF-003 | V3_Factory_Asset_CONOPS.md | Factory asset manufacturing model: assets as governed capability packages. |
| SRD-SCAF-003 | V3_Factory_Asset_SRD.md | Factory asset architecture requirements: assets, contracts, manifests, providers, materializers, verification, telemetry, upgrade, composition, catalog. |
| TSD-SCAF-003 | V3_Factory_Asset_TSD.md | Factory asset architecture implementation topology. |
| CONOPS-SCAF-004 | V4_Factory_Asset_CONOPS.md | Operational governance addendum: materializer governance, overlays, templates, patches, pragmatic verification. |
| SRD-SCAF-004 | V4_Factory_Asset_SRD.md | Governance requirements for materializers, overlays, templates, patches, verification, governance. |
| TSD-SCAF-004 | V4_Factory_Asset_TSD.md | Materializer and overlay architecture with bounded verification. |
| CONOPS-SCAF-005 | V5_Factory_Asset_CONOPS.md | Hybrid asset + operational intelligence CONOPS. |
| SRD-SCAF-005 | V5_Factory_Asset_SRD.md | Hybrid storage, operational DB, lineage, dependency intelligence, artifact storage, innovation lab requirements. |
| TSD-SCAF-005 | V5_Factory_Asset_TSD.md | Hybrid storage topology, Postgres operational intelligence, object storage, dependency graph, Innovation Lab isolation. |
| GAP-SAAS-001 | Missing_SaaS_Platform_Components.html | Gap analysis and implementation backlog for missing SaaS platform capabilities. |
| ASSESS-ALIGN-001 | SRD and TSD Alignment Assessment for the SaaS Factory.html | Alignment assessment: conceptually aligned but not baseline-ready; traceability and implementation gaps. |
| ASSESS-ALIGN-002 | Alignment Assessment of the SaaS Factory Documents.html | Alignment assessment with specific breakdowns of strong and weak alignment. |
| REVIEW-TSD-001 | Fair Technical Review of the SaaS Factory TSD.html | Technical review: TSD is good architecture narrative but weak implementation-grade spec; needs ICD, schemas, manifest spec, VDD. |
| LAB-GOV-001 | innovation_lab_governance_architecture.html | Innovation Lab governance architecture: intent/knowledge, contracts, execution, verification, promotion, architectural memory. |

---

# 3. V6 Requirement Categories

| Prefix | Category |
| --- | --- |
| SCAF-GEN | General manufacturing system |
| SCAF-ARC | Architecture and boundaries |
| SCAF-KRN | Factory kernel |
| SCAF-OPS | Operator surfaces and operations |
| SCAF-ASSET | Factory assets |
| SCAF-CON | Contracts |
| SCAF-MAN | Manifests |
| SCAF-PROV | Provider adapters |
| SCAF-MAT | Materializers |
| SCAF-OVR | Overlays |
| SCAF-TPL | Templates |
| SCAF-PAT | Patches |
| SCAF-PKG | Package management |
| SCAF-COMP | Composition |
| SCAF-CAT | Catalog |
| SCAF-LAB | Innovation Lab |
| SCAF-DOM | Domain profiles |
| SCAF-AGT | AI governance |
| SCAF-MEM | Architectural memory |
| SCAF-VER | Verification |
| SCAF-SEC | Security |
| SCAF-TEL | Telemetry and observability |
| SCAF-UPG | Upgrade and rollback |
| SCAF-DAT | Registry and state |
| SCAF-FILE | Declarative file assets |
| SCAF-DB | Operational intelligence database |
| SCAF-LIN | Lineage |
| SCAF-DEP | Dependency intelligence |
| SCAF-ART | Artifact storage |
| SCAF-API | API gateway platform |
| SCAF-EVT | Event platform |
| SCAF-WKF | Workflow/process platform |
| SCAF-OBS | Observability platform |
| SCAF-AI | AI capability platform |
| SCAF-SEARCH | Search platform |
| SCAF-RT | Real-time platform |
| SCAF-ADMIN | Admin/support platform |
| SCAF-CFG | Secrets and configuration |
| SCAF-POL | Policy engine |
| SCAF-ANL | Analytics |
| SCAF-NFR | Non-functional requirements |

---

# 4. Canonical V6 Requirements

The following requirements are the V6 canonical baseline. Legacy IDs are preserved in Appendix A and shall be treated as imported source requirements unless explicitly superseded during future baselining.

| ID | Requirement | Source Legacy |
| --- | --- | --- |
| SCAF-GEN-001 | Operate as a governed software manufacturing system | merged |
| SCAF-GEN-002 | Manufacture reusable SaaS capability assets as primary products | merged |
| SCAF-GEN-003 | Support deterministic assembly of generated applications from governed assets | merged |
| SCAF-GEN-004 | Maintain auditability, reproducibility, and rollback safety for all lifecycle operations | merged |
| SCAF-GEN-005 | Support CLI, Web Control Plane, and MCP/agent-assisted workflows through the same kernel | merged |
| SCAF-ARC-001 | Implement a single-kernel architecture for all mutations | merged |
| SCAF-ARC-002 | Separate operator surfaces from lifecycle execution | merged |
| SCAF-ARC-003 | Separate declarative asset source-of-truth from operational intelligence | merged |
| SCAF-ARC-004 | Isolate Innovation Lab workflows from promoted catalog workflows | merged |
| SCAF-ARC-005 | Support layered separation of concerns across assets, kernel, state, and generated products | merged |
| SCAF-KRN-001 | Provide blueprint creation and validation services | merged |
| SCAF-KRN-002 | Compose capability graphs deterministically | merged |
| SCAF-KRN-003 | Execute materializers only through controlled plan/apply workflows | merged |
| SCAF-KRN-004 | Execute verification profiles and promotion gates | merged |
| SCAF-KRN-005 | Record operation history, snapshots, lineage, and rollback evidence | merged |
| SCAF-OPS-001 | Provide CLI workflows for engineering operations | merged |
| SCAF-OPS-002 | Provide Web Control Plane workflows for approvals, history, diffs, and evidence review | merged |
| SCAF-OPS-003 | Provide MCP/agent workflow entry points without bypassing the kernel | merged |
| SCAF-OPS-004 | Expose operation history, diff visibility, snapshots, verification results, rollback actions, and promotion workflows | merged |
| SCAF-OPS-005 | Generate operation records for every dry-run, apply, verification, promotion, upgrade, rollback, and agent-assisted action | merged |
| SCAF-ASSET-001 | Define factory assets as reusable governed capability packages | merged |
| SCAF-ASSET-002 | Support standalone usage and composability | merged |
| SCAF-ASSET-003 | Support semantic versioning and dependency resolution | merged |
| SCAF-ASSET-004 | Support upgrade safety and rollback compatibility | merged |
| SCAF-ASSET-005 | Preserve ownership, lifecycle state, verification evidence, and promotion status | merged |
| SCAF-CON-001 | Define explicit public contracts for each asset | merged |
| SCAF-CON-002 | Define APIs, events, schemas, configuration contracts, and provider expectations | merged |
| SCAF-CON-003 | Support version negotiation and compatibility rules | merged |
| SCAF-CON-004 | Define allowed boundaries and extension points | merged |
| SCAF-CON-005 | Bind contract verification procedures | merged |
| SCAF-MAN-001 | Define asset manifests containing dependencies, providers, overlays, policies, materializers, telemetry, and verification bindings | merged |
| SCAF-MAN-002 | Support deterministic graph ordering and cycle detection | merged |
| SCAF-MAN-003 | Support provider binding metadata and conflict detection | merged |
| SCAF-MAN-004 | Support composition metadata and policy overrides | merged |
| SCAF-MAN-005 | Support lineage keys and promotion metadata | merged |
| SCAF-PROV-001 | Abstract external/service/provider implementations behind contracts | merged |
| SCAF-PROV-002 | Support interchangeable providers through compatibility matrices | merged |
| SCAF-PROV-003 | Validate provider version and configuration compatibility | merged |
| SCAF-PROV-004 | Support provider-specific runtime configuration without leaking into core contracts | merged |
| SCAF-PROV-005 | Support upgrade validation and rollback-safe provider migration | merged |
| SCAF-MAT-001 | Perform deterministic generation of artifacts | merged |
| SCAF-MAT-002 | Support dry-run, diff, apply, and replay modes | merged |
| SCAF-MAT-003 | Generate source code, infrastructure manifests, runtime bindings, environment files, CI/CD configuration, and verification configs | merged |
| SCAF-MAT-004 | Preserve lineage metadata for every generated artifact | merged |
| SCAF-MAT-005 | Avoid uncontrolled runtime mutation and unmanaged freeform code generation | merged |
| SCAF-OVR-001 | Support explicit environment, provider, policy, and configuration overlays | merged |
| SCAF-OVR-002 | Apply overlays in deterministic order | merged |
| SCAF-OVR-003 | Avoid recursive inheritance chains and uncontrolled environment forks | merged |
| SCAF-OVR-004 | Support reversible replay and lineage tracking | merged |
| SCAF-OVR-005 | Surface overlay diffs before apply | merged |
| SCAF-TPL-001 | Define template ownership by capability asset | merged |
| SCAF-TPL-002 | Declare compatible providers and supported environments | merged |
| SCAF-TPL-003 | Declare semantic version compatibility | merged |
| SCAF-TPL-004 | Support upgrade compatibility validation | merged |
| SCAF-TPL-005 | Avoid unmanaged freeform templates | merged |
| SCAF-PAT-001 | Support reversible patch operations | merged |
| SCAF-PAT-002 | Maintain immutable patch history | merged |
| SCAF-PAT-003 | Support deterministic patch replay | merged |
| SCAF-PAT-004 | Support diff visibility and upgrade compatibility validation | merged |
| SCAF-PAT-005 | Record patch lineage in operational intelligence | merged |
| SCAF-PKG-001 | Support package-centric architecture | merged |
| SCAF-PKG-002 | Support semantic versioning, package publishing, and package promotion | merged |
| SCAF-PKG-003 | Support provider abstraction and dependency graph metadata | merged |
| SCAF-PKG-004 | Support package upgrade validation and rollback safety | merged |
| SCAF-PKG-005 | Support telemetry and verification integration at package level | merged |
| SCAF-COMP-001 | Resolve capability intent into deterministic component plans | merged |
| SCAF-COMP-002 | Resolve dependencies, versions, providers, overlays, and policies | merged |
| SCAF-COMP-003 | Reject invalid graphs, cycles, incompatible providers, and illegal dependencies | merged |
| SCAF-COMP-004 | Produce composition plans that are reproducible and auditable | merged |
| SCAF-COMP-005 | Bind composition outputs to verification and materialization plans | merged |
| SCAF-CAT-001 | Maintain a governed asset catalog | merged |
| SCAF-CAT-002 | Store asset versions, compatibility metadata, verification evidence, upgrade policies, promotion status, and dependency lineage | merged |
| SCAF-CAT-003 | Separate experimental assets from promoted assets | merged |
| SCAF-CAT-004 | Support catalog query, dependency traversal, and impact analysis | merged |
| SCAF-CAT-005 | Block unverified or unauthorized promotion | merged |
| SCAF-LAB-001 | Support isolated experimental capability engineering | merged |
| SCAF-LAB-002 | Support contract-first asset development | merged |
| SCAF-LAB-003 | Support provider adapter, domain profile, materializer, telemetry, verification, and upgrade-policy creation | merged |
| SCAF-LAB-004 | Support promotion from Experimental to Candidate to Verified to Promoted to Deprecated | merged |
| SCAF-LAB-005 | Support reversible rejection and isolated telemetry | merged |
| SCAF-DOM-001 | Support vertical specialization without creating separate factories | merged |
| SCAF-DOM-002 | Define vocabulary, workflow models, compliance mappings, validation constraints, and telemetry semantics | merged |
| SCAF-DOM-003 | Support immutable domain profile versions pinned by products/assets | merged |
| SCAF-DOM-004 | Support provider overrides and migration rules | merged |
| SCAF-DOM-005 | Support domain verification and upgrade validation | merged |
| SCAF-AGT-001 | Require AI agents to operate only through approved kernel/MCP workflows | merged |
| SCAF-AGT-002 | Prohibit direct repository, filesystem, registry, and promotion mutation by agents | merged |
| SCAF-AGT-003 | Record all AI operations as auditable events | merged |
| SCAF-AGT-004 | Require contract validation, verification gates, and human approval where policy requires | merged |
| SCAF-AGT-005 | Support bounded execution, anti-pattern constraints, and deterministic replay | merged |
| SCAF-MEM-001 | Preserve architectural intent, assumptions, invariants, tradeoffs, forbidden changes, and failure history | merged |
| SCAF-MEM-002 | Inject relevant memory into agent planning contexts | merged |
| SCAF-MEM-003 | Support approved patterns and anti-pattern constraints | merged |
| SCAF-MEM-004 | Version architectural memory with assets and domain profiles | merged |
| SCAF-MEM-005 | Treat memory as governance evidence, not informal notes | merged |
| SCAF-VER-001 | Verify contracts, dependencies, providers, schemas, security, tenant isolation, telemetry, scaffold output, deployment readiness, upgrade safety, rollback safety, domain profiles, and hardness profiles | merged |
| SCAF-VER-002 | Remain proportional to operational risk | merged |
| SCAF-VER-003 | Avoid recursive validation explosion and governance paralysis | merged |
| SCAF-VER-004 | Produce durable verification evidence and waiver records | merged |
| SCAF-VER-005 | Block promotion when required gates fail | merged |
| SCAF-SEC-001 | Enforce operator authentication and authorization | merged |
| SCAF-SEC-002 | Support secure secret management and configuration injection | merged |
| SCAF-SEC-003 | Support encrypted registry/operational storage and artifact integrity | merged |
| SCAF-SEC-004 | Support signed promotions and immutable audit records | merged |
| SCAF-SEC-005 | Support policy enforcement, tenant isolation validation, and technical control mapping for sensitive profiles | merged |
| SCAF-TEL-001 | Record lifecycle, operation, composition, verification, deployment, upgrade, rollback, promotion, and agent telemetry | merged |
| SCAF-TEL-002 | Support structured event schemas and OpenTelemetry-compatible semantics | merged |
| SCAF-TEL-003 | Support trace correlation across kernel operations and generated artifacts | merged |
| SCAF-TEL-004 | Define retention, redaction, and sensitivity rules | merged |
| SCAF-TEL-005 | Link telemetry to operation records, lineage, snapshots, and verification evidence | merged |
| SCAF-UPG-001 | Support planned upgrades with dry-run simulation | merged |
| SCAF-UPG-002 | Create snapshots before mutation | merged |
| SCAF-UPG-003 | Validate compatibility, migration, and rollback plans before apply | merged |
| SCAF-UPG-004 | Execute verification-gated upgrades and promotion | merged |
| SCAF-UPG-005 | Support rollback execution, restore validation, and rollback evidence | merged |
| SCAF-DAT-001 | Maintain registry/state for assets, versions, products, runs, snapshots, operations, verification evidence, promotions, rollbacks, and lineage | merged |
| SCAF-DAT-002 | Support immutable operation records and replayable histories | merged |
| SCAF-DAT-003 | Support transaction boundaries for mutation workflows | merged |
| SCAF-DAT-004 | Support queryable read models for operator surfaces | merged |
| SCAF-DAT-005 | Support backup, restore, and state integrity validation | merged |
| SCAF-FILE-001 | Keep canonical asset definitions as file-based declarative assets | merged |
| SCAF-FILE-002 | Support Git workflows, semantic versioning, diffs, reproducible builds, provider portability, and rollback compatibility | merged |
| SCAF-FILE-003 | Store contracts, manifests, recipes, providers, materializers, verification profiles, telemetry schemas, prompts, policies, templates, and upgrade policies as governed assets | merged |
| SCAF-FILE-004 | Avoid storing canonical asset definitions in the operational database | merged |
| SCAF-FILE-005 | Support package registry and artifact store publication | merged |
| SCAF-DB-001 | Store operational execution records, verification history, dependency graph intelligence, telemetry, upgrade lineage, rollback history, promotion history, execution logs, provider compatibility results, and analytics | merged |
| SCAF-DB-002 | Support operational querying and indexed read models | merged |
| SCAF-DB-003 | Avoid becoming the canonical asset definition system | merged |
| SCAF-DB-004 | Support recursive dependency and impact queries | merged |
| SCAF-DB-005 | Preserve derived operational intelligence from factory execution | merged |
| SCAF-LIN-001 | Maintain immutable operational lineage | merged |
| SCAF-LIN-002 | Support dependency traversal and upgrade impact analysis | merged |
| SCAF-LIN-003 | Support provider compatibility and rollback lineage | merged |
| SCAF-LIN-004 | Link generated artifacts to assets, versions, overlays, patches, materializers, verification evidence, and operation records | merged |
| SCAF-LIN-005 | Support reproducibility audits | merged |
| SCAF-DEP-001 | Maintain dependency graphs in operational storage | merged |
| SCAF-DEP-002 | Support recursive dependency queries, compatibility analysis, composition impact analysis, and provider dependency resolution | merged |
| SCAF-DEP-003 | Block illegal, cyclic, and incompatible dependencies | merged |
| SCAF-DEP-004 | Support dependency-diff reporting across versions | merged |
| SCAF-DEP-005 | Support dependency evidence in verification reports | merged |
| SCAF-ART-001 | Support immutable object storage for generated artifacts, logs, reports, snapshots, rollback archives, telemetry exports, and verification evidence | merged |
| SCAF-ART-002 | Support artifact promotion lineage and integrity checks | merged |
| SCAF-ART-003 | Support rollback recovery from promoted artifacts and snapshots | merged |
| SCAF-ART-004 | Support retention policies and access controls | merged |
| SCAF-ART-005 | Support large artifact storage outside Git where appropriate | merged |
| SCAF-API-001 | Provide reusable API gateway capability packages | merged |
| SCAF-API-002 | Support API key management, rate limiting, tenant-aware quotas, webhook management, API analytics, API versioning, request governance, and access policies | merged |
| SCAF-API-003 | Support api-gateway-core, api-key-manager, rate-limiter, webhook-platform, and api-analytics assets | merged |
| SCAF-API-004 | Treat API gateway capabilities as factory assets | merged |
| SCAF-API-005 | Verify API policies and tenant isolation | merged |
| SCAF-EVT-001 | Provide reusable event bus, queue, dead-letter queue, schema registry, replay, and asynchronous orchestration capabilities | merged |
| SCAF-EVT-002 | Support event schemas and event replay policies | merged |
| SCAF-EVT-003 | Support pub/sub and producer-consumer patterns | merged |
| SCAF-EVT-004 | Support failure recovery through DLQ and retry policies | merged |
| SCAF-EVT-005 | Verify event compatibility and replay safety | merged |
| SCAF-WKF-001 | Provide long-running workflow, approval flow, retry orchestration, state-machine, compensation, and saga capabilities | merged |
| SCAF-WKF-002 | Support workflow-engine, state-machine-engine, approval-workflows, and saga-engine assets | merged |
| SCAF-WKF-003 | Support human gates and operational approvals | merged |
| SCAF-WKF-004 | Support workflow telemetry and evidence | merged |
| SCAF-WKF-005 | Verify workflow state transitions and compensation behavior | merged |
| SCAF-OBS-001 | Provide reusable tracing, metrics, dashboards, alert routing, service map, and operational visibility capabilities | merged |
| SCAF-OBS-002 | Support OpenTelemetry-compatible instrumentation | merged |
| SCAF-OBS-003 | Support runtime topology and service health visibility | merged |
| SCAF-OBS-004 | Support alert routing and evidence collection | merged |
| SCAF-OBS-005 | Support observability as both generated product capability and factory internal capability | merged |
| SCAF-AI-001 | Provide reusable AI provider abstraction, prompt orchestration, memory injection, tool runtime, retrieval pipelines, and AI execution governance | merged |
| SCAF-AI-002 | Support vector search and retrieval integration | merged |
| SCAF-AI-003 | Support model/provider portability | merged |
| SCAF-AI-004 | Support prompt/version/provenance records | merged |
| SCAF-AI-005 | Verify AI capability boundaries and policy constraints | merged |
| SCAF-SEARCH-001 | Provide reusable full-text search, indexing pipeline, vector search, tenant-aware search, relevance, and filtering abstractions | merged |
| SCAF-SEARCH-002 | Support postgres, elastic/open search, and vector search providers | merged |
| SCAF-SEARCH-003 | Support indexing-engine assets | merged |
| SCAF-SEARCH-004 | Support search security and tenant boundaries | merged |
| SCAF-SEARCH-005 | Verify index schemas and rebuild/replay behavior | merged |
| SCAF-RT-001 | Provide reusable websocket, subscription, presence, live synchronization, and realtime event distribution capabilities | merged |
| SCAF-RT-002 | Support realtime-websocket, pubsub-core, presence-engine, and live-sync assets | merged |
| SCAF-RT-003 | Support tenant-aware realtime channels | merged |
| SCAF-RT-004 | Support backpressure and disconnection recovery | merged |
| SCAF-RT-005 | Verify subscription authorization and replay rules | merged |
| SCAF-ADMIN-001 | Provide admin console, support tooling, impersonation, tenant repair, and operational override capabilities | merged |
| SCAF-ADMIN-002 | Enforce high-assurance authorization and audit records | merged |
| SCAF-ADMIN-003 | Support safe operational repair workflows | merged |
| SCAF-ADMIN-004 | Support break-glass and approval policies where required | merged |
| SCAF-ADMIN-005 | Verify all privileged operations | merged |
| SCAF-CFG-001 | Provide centralized runtime configuration and secret lifecycle management | merged |
| SCAF-CFG-002 | Support config inheritance, environment propagation, feature configuration, and runtime overrides | merged |
| SCAF-CFG-003 | Support env-resolution and secrets-manager assets | merged |
| SCAF-CFG-004 | Enforce secret redaction in telemetry and logs | merged |
| SCAF-CFG-005 | Verify configuration overlay resolution and secret injection boundaries | merged |
| SCAF-POL-001 | Provide runtime policy evaluation, policy-as-code, deployment policy enforcement, compliance policies, policy registry, and policy runtime assets | merged |
| SCAF-POL-002 | Bind policies to verification and runtime enforcement points | merged |
| SCAF-POL-003 | Support policy versioning and waivers | merged |
| SCAF-POL-004 | Support policy evidence in operation records | merged |
| SCAF-POL-005 | Verify policy effect before promotion | merged |
| SCAF-ANL-001 | Provide event analytics, reporting, dashboards, tenant analytics, BI aggregation, and product/factory intelligence | merged |
| SCAF-ANL-002 | Support analytics-core, reporting-engine, dashboard-builder, and tenant-analytics assets | merged |
| SCAF-ANL-003 | Separate analytics read models from operational mutation paths | merged |
| SCAF-ANL-004 | Support retention and privacy controls | merged |
| SCAF-ANL-005 | Verify analytics schemas and data lineage | merged |
| SCAF-NFR-001 | Support determinism, reproducibility, replayability, maintainability, extensibility, scalability, observability, recoverability, compatibility, audit integrity, bounded verification complexity, and operational cost control | merged |
| SCAF-NFR-002 | Support future runtime families without forking the kernel | merged |
| SCAF-NFR-003 | Support modular deployment and capability evolution | merged |
| SCAF-NFR-004 | Support performance budgets for composition, materialization, verification, and query operations | merged |
| SCAF-NFR-005 | Support architecture governance without overengineering or recursive control systems | merged |

---

# 5. Requirement-to-Verification Strategy

| Requirement Domain | Verification Method | Evidence Artifact |
|---|---|---|
| SCAF-GEN | Lifecycle scenario validation | Operational validation report |
| SCAF-ARC | Architecture review + topology validation | Architecture decision record + topology evidence |
| SCAF-KRN | Kernel API/unit/integration tests | Kernel service test reports |
| SCAF-OPS | CLI/Web/MCP workflow tests | Operator workflow evidence |
| SCAF-ASSET / CON / MAN | Schema and contract validation | Asset contract verification report |
| SCAF-PROV | Provider compatibility tests | Provider matrix and test result |
| SCAF-MAT / OVR / TPL / PAT | Determinism, diff, replay, and rollback tests | Materialization evidence bundle |
| SCAF-COMP / DEP | Graph validation and impact analysis | Composition plan and dependency report |
| SCAF-LAB / CAT | Promotion gate validation | Promotion evidence package |
| SCAF-DOM | Domain profile migration and validation tests | Domain profile verification report |
| SCAF-AGT / MEM | Agent constraint and replay tests | AI operation provenance record |
| SCAF-VER | Gate execution tests | Verification run evidence |
| SCAF-SEC | Security control validation | Security verification report |
| SCAF-TEL / OBS | Telemetry schema and trace validation | Telemetry conformance report |
| SCAF-UPG | Upgrade dry-run, migration, rollback tests | Upgrade/rollback evidence bundle |
| SCAF-DAT / DB / LIN | State integrity and lineage query tests | Data integrity and lineage report |
| SCAF-ART | Artifact immutability and recovery tests | Artifact integrity report |
| SCAF-API / EVT / WKF / AI / SEARCH / RT / ADMIN / CFG / POL / ANL | Capability-specific contract tests | Capability verification profile result |
| SCAF-NFR | Non-functional test suite | NFR validation report |

---

# 6. Engineering Problem and Pattern Traceability

| Engineering Problem Extracted from Requirements | Primary V6 Requirement Domains | Pattern / Architectural Response |
|---|---|---|
| Operator and agent surfaces could mutate state inconsistently | SCAF-ARC, SCAF-KRN, SCAF-OPS, SCAF-AGT | Single Kernel, API Gateway-like Kernel API, Command pattern |
| Reusable SaaS capabilities need portability | SCAF-ASSET, SCAF-CON, SCAF-PROV, SCAF-PKG | Package-centric architecture, Contract-first design, Adapter pattern |
| Generated outputs can drift | SCAF-MAT, SCAF-OVR, SCAF-TPL, SCAF-PAT | Deterministic materializer, Overlay governance, Patch replay |
| Verification can become unbounded | SCAF-VER, SCAF-GOV, SCAF-NFR | Risk-based verification, bounded gate catalog |
| Operational history needs queryability without making DB canonical | SCAF-FILE, SCAF-DB, SCAF-LIN | Hybrid file + operational intelligence architecture |
| Upgrades can break generated systems | SCAF-UPG, SCAF-DEP, SCAF-ART | Snapshot, dry-run, compatibility checks, rollback pattern |
| AI can drift or bypass architecture | SCAF-AGT, SCAF-MEM, SCAF-SEC | Agent constraint model, human-in-the-loop, architectural memory |
| SaaS capabilities are missing from platform baseline | SCAF-API, SCAF-EVT, SCAF-WKF, SCAF-OBS, SCAF-AI, SCAF-SEARCH, SCAF-RT, SCAF-ADMIN, SCAF-CFG, SCAF-POL, SCAF-ANL | Capability asset roadmap and reusable platform primitives |

---

# 7. Legacy Requirement Category Inventory

The following category prefixes were imported from previous documents.

| Source | Prefix | Category |
| --- | --- | --- |
| SRD-SF-001 | SRD-GEN | General |
| SRD-SF-001 | SRD-ARC | Architecture |
| SRD-SF-001 | SRD-KRN | Factory Kernel |
| SRD-SF-001 | SRD-LAB | Innovation Lab |
| SRD-SF-001 | SRD-CMP | Components |
| SRD-SF-001 | SRD-DOM | Domain Profiles |
| SRD-SF-001 | SRD-AGT | AI Governance |
| SRD-SF-001 | SRD-VER | Verification |
| SRD-SF-001 | SRD-SEC | Security |
| SRD-SF-001 | SRD-TEL | Telemetry |
| SRD-SF-001 | SRD-OPS | Operations |
| SRD-SF-001 | SRD-UI | Operator Surfaces |
| SRD-SF-001 | SRD-UPG | Upgrade & Rollback |
| SRD-SF-001 | SRD-DAT | Registry & State |
| SRD-SF-001 | SRD-NFR | Non-Functional |
| SRD-SCAF-002 | SCAF-GEN | General |
| SRD-SCAF-002 | SCAF-CAP | Capability Assets |
| SRD-SCAF-002 | SCAF-PKG | Package Management |
| SRD-SCAF-002 | SCAF-API | API Infrastructure |
| SRD-SCAF-002 | SCAF-EVT | Event Infrastructure |
| SRD-SCAF-002 | SCAF-AI | AI Infrastructure |
| SRD-SCAF-002 | SCAF-OBS | Observability |
| SRD-SCAF-002 | SCAF-WKF | Workflow Infrastructure |
| SRD-SCAF-002 | SCAF-SEC | Security |
| SRD-SCAF-002 | SCAF-VER | Verification |
| SRD-SCAF-003 | SCAF-ASSET | Factory Assets |
| SRD-SCAF-003 | SCAF-CON | Contracts |
| SRD-SCAF-003 | SCAF-MAN | Manifests |
| SRD-SCAF-003 | SCAF-PROV | Provider Adapters |
| SRD-SCAF-003 | SCAF-MAT | Materializers |
| SRD-SCAF-003 | SCAF-VER | Verification |
| SRD-SCAF-003 | SCAF-TELE | Telemetry |
| SRD-SCAF-003 | SCAF-UPG | Upgrade Policies |
| SRD-SCAF-003 | SCAF-COMP | Composition |
| SRD-SCAF-003 | SCAF-CAT | Asset Catalog |
| SRD-SCAF-004 | SCAF-MAT | Materializers |
| SRD-SCAF-004 | SCAF-OVR | Overlays |
| SRD-SCAF-004 | SCAF-TPL | Templates |
| SRD-SCAF-004 | SCAF-PAT | Patches |
| SRD-SCAF-004 | SCAF-VER | Verification |
| SRD-SCAF-004 | SCAF-GOV | Governance |
| SRD-SCAF-005 | SCAF-FILE | File Assets |
| SRD-SCAF-005 | SCAF-DB | Operational Database |
| SRD-SCAF-005 | SCAF-LIN | Lineage |
| SRD-SCAF-005 | SCAF-DEP | Dependency Intelligence |
| SRD-SCAF-005 | SCAF-OPS | Operational Records |
| SRD-SCAF-005 | SCAF-ART | Artifact Storage |
| SRD-SCAF-005 | SCAF-INNOV | Innovation Lab |

---

# Appendix A — Legacy Requirement Register Preserved

The following table preserves all source requirement IDs and requirement statements extracted from the previously supplied SRD documents. Duplicate IDs across versions are intentionally preserved with their source document because some prefixes were reused across V3/V4/V5 with evolved meaning.

| Source | ID | Requirement |
| --- | --- | --- |
| SRD-SF-001 | SRD-GEN-001 | The platform shall operate as a software manufacturing system. |
| SRD-SF-001 | SRD-GEN-002 | The platform shall support reusable software capability components. |
| SRD-SF-001 | SRD-GEN-003 | The platform shall support deterministic product assembly. |
| SRD-SF-001 | SRD-GEN-004 | The platform shall support auditability of all operations. |
| SRD-SF-001 | SRD-GEN-005 | The platform shall support rollback-safe lifecycle execution. |
| SRD-SF-001 | SRD-GEN-006 | The platform shall support CLI operation workflows. |
| SRD-SF-001 | SRD-GEN-007 | The platform shall support Web control plane workflows. |
| SRD-SF-001 | SRD-GEN-008 | The platform shall support AI-assisted workflows. |
| SRD-SF-001 | SRD-GEN-009 | The platform shall support snapshot-backed operations. |
| SRD-SF-001 | SRD-GEN-010 | The platform shall support future runtime families. |
| SRD-SF-001 | SRD-ARC-001 | The system shall implement a single-kernel architecture. |
| SRD-SF-001 | SRD-ARC-002 | The kernel shall centralize lifecycle execution. |
| SRD-SF-001 | SRD-ARC-003 | Operator surfaces shall not directly mutate products. |
| SRD-SF-001 | SRD-ARC-004 | All product mutations shall pass through kernel orchestration. |
| SRD-SF-001 | SRD-ARC-005 | The architecture shall support layered separation of concerns. |
| SRD-SF-001 | SRD-ARC-006 | The architecture shall isolate Innovation Lab workflows from production assembly workflows. |
| SRD-SF-001 | SRD-ARC-007 | The architecture shall support immutable snapshots. |
| SRD-SF-001 | SRD-ARC-008 | The architecture shall support versioned component catalogs. |
| SRD-SF-001 | SRD-ARC-009 | The architecture shall support extensible provider adapters. |
| SRD-SF-001 | SRD-ARC-010 | The architecture shall support domain profile specialization. |
| SRD-SF-001 | SRD-KRN-001 | The kernel shall provide blueprint generation services. |
| SRD-SF-001 | SRD-KRN-002 | The kernel shall validate blueprint structures. |
| SRD-SF-001 | SRD-KRN-003 | The kernel shall compose components deterministically. |
| SRD-SF-001 | SRD-KRN-004 | The kernel shall scaffold products from composition plans. |
| SRD-SF-001 | SRD-KRN-005 | The kernel shall execute verification profiles. |
| SRD-SF-001 | SRD-KRN-006 | The kernel shall manage promotion workflows. |
| SRD-SF-001 | SRD-KRN-007 | The kernel shall maintain operation history. |
| SRD-SF-001 | SRD-KRN-008 | The kernel shall support rollback operations. |
| SRD-SF-001 | SRD-KRN-009 | The kernel shall generate operation records for every lifecycle event. |
| SRD-SF-001 | SRD-KRN-010 | The kernel shall support dry-run execution. |
| SRD-SF-001 | SRD-KRN-011 | The kernel shall support plan/apply execution modes. |
| SRD-SF-001 | SRD-KRN-012 | The kernel shall reject invalid component graphs. |
| SRD-SF-001 | SRD-LAB-001 | The Innovation Lab shall support capability experimentation. |
| SRD-SF-001 | SRD-LAB-002 | The Innovation Lab shall support contract-first component development. |
| SRD-SF-001 | SRD-LAB-003 | The Innovation Lab shall support provider adapter creation. |
| SRD-SF-001 | SRD-LAB-004 | The Innovation Lab shall support materializer development. |
| SRD-SF-001 | SRD-LAB-005 | The Innovation Lab shall support telemetry contract creation. |
| SRD-SF-001 | SRD-LAB-006 | The Innovation Lab shall support verification profile creation. |
| SRD-SF-001 | SRD-LAB-007 | The Innovation Lab shall support upgrade policy creation. |
| SRD-SF-001 | SRD-LAB-008 | The Innovation Lab shall support promotion workflows. |
| SRD-SF-001 | SRD-LAB-009 | The Innovation Lab shall support experimental component states. |
| SRD-SF-001 | SRD-LAB-010 | The Innovation Lab shall isolate experimental assets from promoted assets. |
| SRD-SF-001 | SRD-CMP-001 | Components shall declare explicit contracts. |
| SRD-SF-001 | SRD-CMP-002 | Components shall define allowed boundaries. |
| SRD-SF-001 | SRD-CMP-003 | Components shall define extension points. |
| SRD-SF-001 | SRD-CMP-004 | Components shall declare version identifiers. |
| SRD-SF-001 | SRD-CMP-005 | Components shall support provider abstraction. |
| SRD-SF-001 | SRD-CMP-006 | Components shall support dependency declaration. |
| SRD-SF-001 | SRD-CMP-007 | Components shall support verification binding. |
| SRD-SF-001 | SRD-CMP-008 | Components shall support telemetry binding. |
| SRD-SF-001 | SRD-CMP-009 | Components shall support upgrade policies. |
| SRD-SF-001 | SRD-CMP-010 | Components shall support rollback compatibility. |
| SRD-SF-001 | SRD-DOM-001 | Domain profiles shall support vertical specialization. |
| SRD-SF-001 | SRD-DOM-002 | Domain profiles shall define vocabulary sets. |
| SRD-SF-001 | SRD-DOM-003 | Domain profiles shall define workflow models. |
| SRD-SF-001 | SRD-DOM-004 | Domain profiles shall define compliance mappings. |
| SRD-SF-001 | SRD-DOM-005 | Domain profiles shall support immutable versioning. |
| SRD-SF-001 | SRD-DOM-006 | Products shall reference explicit domain profile versions. |
| SRD-SF-001 | SRD-DOM-007 | Domain profiles shall support provider overrides. |
| SRD-SF-001 | SRD-DOM-008 | Domain profiles shall support validation constraints. |
| SRD-SF-001 | SRD-DOM-009 | Domain profiles shall support telemetry specialization. |
| SRD-SF-001 | SRD-DOM-010 | Domain profiles shall support upgrade migration rules. |
| SRD-SF-001 | SRD-AGT-001 | AI agents shall operate through the kernel only. |
| SRD-SF-001 | SRD-AGT-002 | AI agents shall not directly modify repositories. |
| SRD-SF-001 | SRD-AGT-003 | AI operations shall be recorded as auditable events. |
| SRD-SF-001 | SRD-AGT-004 | AI changes shall pass contract validation. |
| SRD-SF-001 | SRD-AGT-005 | AI changes shall pass verification gates. |
| SRD-SF-001 | SRD-AGT-006 | AI changes shall support human approval workflows. |
| SRD-SF-001 | SRD-AGT-007 | AI context shall support architectural memory injection. |
| SRD-SF-001 | SRD-AGT-008 | AI workflows shall support anti-pattern constraints. |
| SRD-SF-001 | SRD-AGT-009 | AI workflows shall support bounded execution policies. |
| SRD-SF-001 | SRD-AGT-010 | AI workflows shall support deterministic replay. |
| SRD-SF-001 | SRD-VER-001 | The system shall support contract verification. |
| SRD-SF-001 | SRD-VER-002 | The system shall support dependency verification. |
| SRD-SF-001 | SRD-VER-003 | The system shall support security verification. |
| SRD-SF-001 | SRD-VER-004 | The system shall support scaffold verification. |
| SRD-SF-001 | SRD-VER-005 | The system shall support telemetry verification. |
| SRD-SF-001 | SRD-VER-006 | The system shall support deployment verification. |
| SRD-SF-001 | SRD-VER-007 | The system shall support upgrade verification. |
| SRD-SF-001 | SRD-VER-008 | The system shall support rollback verification. |
| SRD-SF-001 | SRD-VER-009 | The system shall support domain profile verification. |
| SRD-SF-001 | SRD-VER-010 | The system shall support hardness profile execution. |
| SRD-SF-001 | SRD-SEC-001 | The system shall align with NIST SSDF principles. |
| SRD-SF-001 | SRD-SEC-002 | The system shall support OWASP ASVS validation. |
| SRD-SF-001 | SRD-SEC-003 | The system shall enforce operator authorization. |
| SRD-SF-001 | SRD-SEC-004 | The system shall enforce tenant isolation validation. |
| SRD-SF-001 | SRD-SEC-005 | The system shall support encrypted registry storage. |
| SRD-SF-001 | SRD-SEC-006 | The system shall support audit log integrity. |
| SRD-SF-001 | SRD-SEC-007 | The system shall support immutable operation records. |
| SRD-SF-001 | SRD-SEC-008 | The system shall support signed component promotion. |
| SRD-SF-001 | SRD-SEC-009 | The system shall support secure secret management. |
| SRD-SF-001 | SRD-SEC-010 | The system shall reject unverified component promotion. |
| SRD-SF-001 | SRD-TEL-001 | The system shall record lifecycle telemetry. |
| SRD-SF-001 | SRD-TEL-002 | The system shall record operation telemetry. |
| SRD-SF-001 | SRD-TEL-003 | The system shall record verification telemetry. |
| SRD-SF-001 | SRD-TEL-004 | The system shall record upgrade telemetry. |
| SRD-SF-001 | SRD-TEL-005 | The system shall record rollback telemetry. |
| SRD-SF-001 | SRD-TEL-006 | The system shall support structured event schemas. |
| SRD-SF-001 | SRD-TEL-007 | The system shall support OpenTelemetry-compatible semantics. |
| SRD-SF-001 | SRD-TEL-008 | The system shall support component-level telemetry. |
| SRD-SF-001 | SRD-TEL-009 | The system shall support agent activity telemetry. |
| SRD-SF-001 | SRD-TEL-010 | The system shall support telemetry retention policies. |
| SRD-SF-001 | SRD-UI-001 | The system shall provide a CLI surface. |
| SRD-SF-001 | SRD-UI-002 | The system shall provide a web control plane. |
| SRD-SF-001 | SRD-UI-003 | The system shall support MCP orchestration. |
| SRD-SF-001 | SRD-UI-004 | Operator surfaces shall use shared kernel services. |
| SRD-SF-001 | SRD-UI-005 | Operator surfaces shall expose operation history. |
| SRD-SF-001 | SRD-UI-006 | Operator surfaces shall expose diff visibility. |
| SRD-SF-001 | SRD-UI-007 | Operator surfaces shall expose snapshot history. |
| SRD-SF-001 | SRD-UI-008 | Operator surfaces shall expose verification results. |
| SRD-SF-001 | SRD-UI-009 | Operator surfaces shall expose rollback actions. |
| SRD-SF-001 | SRD-UI-010 | Operator surfaces shall expose promotion workflows. |
| SRD-SF-001 | SRD-UPG-001 | The system shall support planned upgrades. |
| SRD-SF-001 | SRD-UPG-002 | The system shall create snapshots before mutation. |
| SRD-SF-001 | SRD-UPG-003 | The system shall support dry-run upgrade simulation. |
| SRD-SF-001 | SRD-UPG-004 | The system shall support rollback-safe upgrades. |
| SRD-SF-001 | SRD-UPG-005 | The system shall support verification-gated upgrades. |
| SRD-SF-001 | SRD-UPG-006 | The system shall support migration validation. |
| SRD-SF-001 | SRD-UPG-007 | The system shall support component compatibility checks. |
| SRD-SF-001 | SRD-UPG-008 | The system shall support rollback execution. |
| SRD-SF-001 | SRD-UPG-009 | The system shall support rollback verification. |
| SRD-SF-001 | SRD-UPG-010 | The system shall support snapshot restoration. |
| SRD-SF-001 | SRD-DAT-001 | The system shall maintain a component registry. |
| SRD-SF-001 | SRD-DAT-002 | The system shall maintain product snapshots. |
| SRD-SF-001 | SRD-DAT-003 | The system shall maintain operation records. |
| SRD-SF-001 | SRD-DAT-004 | The system shall maintain verification records. |
| SRD-SF-001 | SRD-DAT-005 | The system shall maintain promotion history. |
| SRD-SF-001 | SRD-DAT-006 | The system shall maintain rollback history. |
| SRD-SF-001 | SRD-DAT-007 | The system shall support immutable registry identifiers. |
| SRD-SF-001 | SRD-DAT-008 | The system shall support historical replay. |
| SRD-SF-001 | SRD-DAT-009 | The system shall support lineage tracking. |
| SRD-SF-001 | SRD-DAT-010 | The system shall support state recovery. |
| SRD-SF-001 | SRD-NFR-001 | The system shall support deterministic execution. |
| SRD-SF-001 | SRD-NFR-002 | The system shall support replayable operations. |
| SRD-SF-001 | SRD-NFR-003 | The system shall support horizontal scalability. |
| SRD-SF-001 | SRD-NFR-004 | The system shall support extensibility. |
| SRD-SF-001 | SRD-NFR-005 | The system shall support maintainability. |
| SRD-SF-001 | SRD-NFR-006 | The system shall support observability. |
| SRD-SF-001 | SRD-NFR-007 | The system shall support recoverability. |
| SRD-SF-001 | SRD-NFR-008 | The system shall support modular deployment. |
| SRD-SF-001 | SRD-NFR-009 | The system shall support long-term version compatibility. |
| SRD-SF-001 | SRD-NFR-010 | The system shall support high audit integrity. |
| SRD-SCAF-002 | SCAF-GEN-001 | The platform shall manufacture reusable SaaS capability assets. |
| SRD-SCAF-002 | SCAF-GEN-002 | The platform shall support package-centric architecture. |
| SRD-SCAF-002 | SCAF-GEN-003 | The platform shall support reusable infrastructure primitives. |
| SRD-SCAF-002 | SCAF-GEN-004 | The platform shall support capability composition. |
| SRD-SCAF-002 | SCAF-GEN-005 | The platform shall support provider abstraction. |
| SRD-SCAF-002 | SCAF-CAP-001 | Capability assets shall define explicit contracts. |
| SRD-SCAF-002 | SCAF-CAP-002 | Capability assets shall define APIs. |
| SRD-SCAF-002 | SCAF-CAP-003 | Capability assets shall define event schemas. |
| SRD-SCAF-002 | SCAF-CAP-004 | Capability assets shall define telemetry contracts. |
| SRD-SCAF-002 | SCAF-CAP-005 | Capability assets shall define upgrade policies. |
| SRD-SCAF-002 | SCAF-CAP-006 | Capability assets shall define rollback compatibility. |
| SRD-SCAF-002 | SCAF-CAP-007 | Capability assets shall support standalone usage. |
| SRD-SCAF-002 | SCAF-CAP-008 | Capability assets shall support composability. |
| SRD-SCAF-002 | SCAF-PKG-001 | Packages shall support semantic versioning. |
| SRD-SCAF-002 | SCAF-PKG-002 | Packages shall support provider abstraction. |
| SRD-SCAF-002 | SCAF-PKG-003 | Packages shall support dependency graphs. |
| SRD-SCAF-002 | SCAF-PKG-004 | Packages shall support upgrade validation. |
| SRD-SCAF-002 | SCAF-PKG-005 | Packages shall support rollback safety. |
| SRD-SCAF-002 | SCAF-PKG-006 | Packages shall support telemetry integration. |
| SRD-SCAF-002 | SCAF-API-001 | The platform shall support API gateway capabilities. |
| SRD-SCAF-002 | SCAF-API-002 | The platform shall support API key management. |
| SRD-SCAF-002 | SCAF-API-003 | The platform shall support rate limiting. |
| SRD-SCAF-002 | SCAF-API-004 | The platform shall support webhook orchestration. |
| SRD-SCAF-002 | SCAF-API-005 | The platform shall support API analytics. |
| SRD-SCAF-002 | SCAF-EVT-001 | The platform shall support event buses. |
| SRD-SCAF-002 | SCAF-EVT-002 | The platform shall support dead-letter queues. |
| SRD-SCAF-002 | SCAF-EVT-003 | The platform shall support event replay. |
| SRD-SCAF-002 | SCAF-EVT-004 | The platform shall support event schemas. |
| SRD-SCAF-002 | SCAF-EVT-005 | The platform shall support asynchronous orchestration. |
| SRD-SCAF-002 | SCAF-WKF-001 | The platform shall support long-running workflows. |
| SRD-SCAF-002 | SCAF-WKF-002 | The platform shall support approval workflows. |
| SRD-SCAF-002 | SCAF-WKF-003 | The platform shall support saga orchestration. |
| SRD-SCAF-002 | SCAF-WKF-004 | The platform shall support state-machine execution. |
| SRD-SCAF-002 | SCAF-WKF-005 | The platform shall support retry orchestration. |
| SRD-SCAF-002 | SCAF-OBS-001 | The platform shall support distributed tracing. |
| SRD-SCAF-002 | SCAF-OBS-002 | The platform shall support metrics aggregation. |
| SRD-SCAF-002 | SCAF-OBS-003 | The platform shall support service maps. |
| SRD-SCAF-002 | SCAF-OBS-004 | The platform shall support runtime dashboards. |
| SRD-SCAF-002 | SCAF-OBS-005 | The platform shall support alert routing. |
| SRD-SCAF-002 | SCAF-AI-001 | The platform shall support AI provider abstraction. |
| SRD-SCAF-002 | SCAF-AI-002 | The platform shall support prompt orchestration. |
| SRD-SCAF-002 | SCAF-AI-003 | The platform shall support retrieval systems. |
| SRD-SCAF-002 | SCAF-AI-004 | The platform shall support AI memory injection. |
| SRD-SCAF-002 | SCAF-AI-005 | The platform shall support AI execution governance. |
| SRD-SCAF-003 | SCAF-ASSET-001 | Factory assets shall be reusable capability packages. |
| SRD-SCAF-003 | SCAF-ASSET-002 | Factory assets shall support standalone usage. |
| SRD-SCAF-003 | SCAF-ASSET-003 | Factory assets shall support composability. |
| SRD-SCAF-003 | SCAF-ASSET-004 | Factory assets shall support semantic versioning. |
| SRD-SCAF-003 | SCAF-ASSET-005 | Factory assets shall support dependency resolution. |
| SRD-SCAF-003 | SCAF-ASSET-006 | Factory assets shall support upgrade safety. |
| SRD-SCAF-003 | SCAF-ASSET-007 | Factory assets shall support rollback compatibility. |
| SRD-SCAF-003 | SCAF-CON-001 | Assets shall define explicit contracts. |
| SRD-SCAF-003 | SCAF-CON-002 | Contracts shall define public APIs. |
| SRD-SCAF-003 | SCAF-CON-003 | Contracts shall define event schemas. |
| SRD-SCAF-003 | SCAF-CON-004 | Contracts shall define provider compatibility. |
| SRD-SCAF-003 | SCAF-CON-005 | Contracts shall support version negotiation. |
| SRD-SCAF-003 | SCAF-MAN-001 | Assets shall define manifests. |
| SRD-SCAF-003 | SCAF-MAN-002 | Manifests shall define dependency graphs. |
| SRD-SCAF-003 | SCAF-MAN-003 | Manifests shall define provider bindings. |
| SRD-SCAF-003 | SCAF-MAN-004 | Manifests shall define configuration overlays. |
| SRD-SCAF-003 | SCAF-MAN-005 | Manifests shall support composition metadata. |
| SRD-SCAF-003 | SCAF-PROV-001 | Assets shall support provider abstraction. |
| SRD-SCAF-003 | SCAF-PROV-002 | Assets shall support interchangeable providers. |
| SRD-SCAF-003 | SCAF-PROV-003 | Providers shall define compatibility matrices. |
| SRD-SCAF-003 | SCAF-PROV-004 | Providers shall support upgrade validation. |
| SRD-SCAF-003 | SCAF-PROV-005 | Providers shall support runtime configuration. |
| SRD-SCAF-003 | SCAF-MAT-001 | Assets shall define materializers. |
| SRD-SCAF-003 | SCAF-MAT-002 | Materializers shall generate runtime artifacts. |
| SRD-SCAF-003 | SCAF-MAT-003 | Materializers shall support environment overlays. |
| SRD-SCAF-003 | SCAF-MAT-004 | Materializers shall support deterministic generation. |
| SRD-SCAF-003 | SCAF-MAT-005 | Materializers shall support rollback safety. |
| SRD-SCAF-003 | SCAF-VER-001 | Assets shall define verification profiles. |
| SRD-SCAF-003 | SCAF-VER-002 | Verification profiles shall support provider validation. |
| SRD-SCAF-003 | SCAF-VER-003 | Verification profiles shall support dependency validation. |
| SRD-SCAF-003 | SCAF-VER-004 | Verification profiles shall support upgrade validation. |
| SRD-SCAF-003 | SCAF-VER-005 | Verification profiles shall support rollback validation. |
| SRD-SCAF-003 | SCAF-TELE-001 | Assets shall define telemetry contracts. |
| SRD-SCAF-003 | SCAF-TELE-002 | Telemetry contracts shall define structured events. |
| SRD-SCAF-003 | SCAF-TELE-003 | Telemetry contracts shall define metrics schemas. |
| SRD-SCAF-003 | SCAF-TELE-004 | Telemetry contracts shall support trace correlation. |
| SRD-SCAF-003 | SCAF-TELE-005 | Telemetry contracts shall support operational evidence collection. |
| SRD-SCAF-003 | SCAF-UPG-001 | Assets shall define upgrade policies. |
| SRD-SCAF-003 | SCAF-UPG-002 | Upgrade policies shall define migration paths. |
| SRD-SCAF-003 | SCAF-UPG-003 | Upgrade policies shall define compatibility rules. |
| SRD-SCAF-003 | SCAF-UPG-004 | Upgrade policies shall define rollback procedures. |
| SRD-SCAF-003 | SCAF-UPG-005 | Upgrade policies shall define deprecation policies. |
| SRD-SCAF-003 | SCAF-COMP-001 | Blueprints shall compose factory assets. |
| SRD-SCAF-003 | SCAF-COMP-002 | The kernel shall resolve provider bindings. |
| SRD-SCAF-003 | SCAF-COMP-003 | The composition engine shall resolve dependency graphs. |
| SRD-SCAF-003 | SCAF-COMP-004 | Composition shall support policy overlays. |
| SRD-SCAF-003 | SCAF-COMP-005 | Composition shall support environment overlays. |
| SRD-SCAF-003 | SCAF-CAT-001 | The platform shall maintain a governed asset catalog. |
| SRD-SCAF-003 | SCAF-CAT-002 | The asset catalog shall store verification evidence. |
| SRD-SCAF-003 | SCAF-CAT-003 | The asset catalog shall store compatibility metadata. |
| SRD-SCAF-003 | SCAF-CAT-004 | The asset catalog shall store upgrade policies. |
| SRD-SCAF-003 | SCAF-CAT-005 | The asset catalog shall support dependency lineage. |
| SRD-SCAF-004 | SCAF-MAT-001 | Materializers shall support deterministic generation. |
| SRD-SCAF-004 | SCAF-MAT-002 | Materializers shall support reproducible outputs. |
| SRD-SCAF-004 | SCAF-MAT-003 | Materializers shall define ownership metadata. |
| SRD-SCAF-004 | SCAF-MAT-004 | Materializers shall support provider compatibility validation. |
| SRD-SCAF-004 | SCAF-MAT-005 | Materializers shall support rollback-safe generation. |
| SRD-SCAF-004 | SCAF-MAT-006 | Materializers shall support traceable artifact generation. |
| SRD-SCAF-004 | SCAF-MAT-007 | Materializers shall avoid uncontrolled runtime mutation. |
| SRD-SCAF-004 | SCAF-OVR-001 | Overlays shall support environment-scoped configuration. |
| SRD-SCAF-004 | SCAF-OVR-002 | Overlays shall remain reversible. |
| SRD-SCAF-004 | SCAF-OVR-003 | Overlays shall support lineage tracking. |
| SRD-SCAF-004 | SCAF-OVR-004 | Overlays shall avoid recursive inheritance chains. |
| SRD-SCAF-004 | SCAF-OVR-005 | Overlays shall support deterministic replay. |
| SRD-SCAF-004 | SCAF-TPL-001 | Templates shall define owning capability assets. |
| SRD-SCAF-004 | SCAF-TPL-002 | Templates shall define compatible providers. |
| SRD-SCAF-004 | SCAF-TPL-003 | Templates shall define supported environments. |
| SRD-SCAF-004 | SCAF-TPL-004 | Templates shall support semantic version compatibility. |
| SRD-SCAF-004 | SCAF-TPL-005 | Templates shall support upgrade compatibility validation. |
| SRD-SCAF-004 | SCAF-PAT-001 | Patches shall support reversibility. |
| SRD-SCAF-004 | SCAF-PAT-002 | Patches shall support immutable history tracking. |
| SRD-SCAF-004 | SCAF-PAT-003 | Patches shall support deterministic replay. |
| SRD-SCAF-004 | SCAF-PAT-004 | Patches shall support upgrade compatibility validation. |
| SRD-SCAF-004 | SCAF-PAT-005 | Patches shall support diff visibility. |
| SRD-SCAF-004 | SCAF-VER-001 | Verification shall remain proportional to operational risk. |
| SRD-SCAF-004 | SCAF-VER-002 | Verification shall prioritize contract integrity validation. |
| SRD-SCAF-004 | SCAF-VER-003 | Verification shall prioritize provider compatibility validation. |
| SRD-SCAF-004 | SCAF-VER-004 | Verification shall prioritize dependency integrity validation. |
| SRD-SCAF-004 | SCAF-VER-005 | Verification shall support upgrade safety validation. |
| SRD-SCAF-004 | SCAF-VER-006 | Verification systems shall avoid recursive validation explosion. |
| SRD-SCAF-004 | SCAF-VER-007 | Verification systems shall avoid excessive governance layering. |
| SRD-SCAF-004 | SCAF-GOV-001 | The factory shall maintain deterministic generation governance. |
| SRD-SCAF-004 | SCAF-GOV-002 | The factory shall maintain immutable operational lineage. |
| SRD-SCAF-004 | SCAF-GOV-003 | The factory shall support reproducible builds. |
| SRD-SCAF-004 | SCAF-GOV-004 | The factory shall support transparent diff visibility. |
| SRD-SCAF-004 | SCAF-GOV-005 | The factory shall avoid uncontrolled generation entropy. |
| SRD-SCAF-005 | SCAF-FILE-001 | Factory assets shall remain file-based declarative assets. |
| SRD-SCAF-005 | SCAF-FILE-002 | File assets shall support semantic versioning. |
| SRD-SCAF-005 | SCAF-FILE-003 | File assets shall support diff visibility. |
| SRD-SCAF-005 | SCAF-FILE-004 | File assets shall support reproducible builds. |
| SRD-SCAF-005 | SCAF-FILE-005 | File assets shall support provider portability. |
| SRD-SCAF-005 | SCAF-FILE-006 | File assets shall support Git-based workflows. |
| SRD-SCAF-005 | SCAF-FILE-007 | File assets shall support rollback compatibility. |
| SRD-SCAF-005 | SCAF-DB-001 | The platform shall maintain operational execution records in a database. |
| SRD-SCAF-005 | SCAF-DB-002 | The platform shall maintain verification history records. |
| SRD-SCAF-005 | SCAF-DB-003 | The platform shall maintain dependency graph intelligence. |
| SRD-SCAF-005 | SCAF-DB-004 | The platform shall maintain operational telemetry records. |
| SRD-SCAF-005 | SCAF-DB-005 | The platform shall maintain upgrade lineage records. |
| SRD-SCAF-005 | SCAF-DB-006 | The platform shall support operational querying. |
| SRD-SCAF-005 | SCAF-DB-007 | The platform shall avoid storing canonical asset definitions in the database. |
| SRD-SCAF-005 | SCAF-LIN-001 | The platform shall maintain immutable operational lineage. |
| SRD-SCAF-005 | SCAF-LIN-002 | The platform shall support dependency traversal. |
| SRD-SCAF-005 | SCAF-LIN-003 | The platform shall support upgrade impact analysis. |
| SRD-SCAF-005 | SCAF-LIN-004 | The platform shall support provider compatibility lineage. |
| SRD-SCAF-005 | SCAF-LIN-005 | The platform shall support rollback lineage tracking. |
| SRD-SCAF-005 | SCAF-DEP-001 | The platform shall maintain dependency graphs in operational storage. |
| SRD-SCAF-005 | SCAF-DEP-002 | The platform shall support recursive dependency queries. |
| SRD-SCAF-005 | SCAF-DEP-003 | The platform shall support compatibility analysis. |
| SRD-SCAF-005 | SCAF-DEP-004 | The platform shall support composition impact analysis. |
| SRD-SCAF-005 | SCAF-DEP-005 | The platform shall support provider dependency resolution. |
| SRD-SCAF-005 | SCAF-ART-001 | Large artifacts shall support object storage integration. |
| SRD-SCAF-005 | SCAF-ART-002 | Generated artifacts shall support immutable storage. |
| SRD-SCAF-005 | SCAF-ART-003 | Artifact storage shall support promotion lineage. |
| SRD-SCAF-005 | SCAF-ART-004 | Artifact storage shall support verification evidence retention. |
| SRD-SCAF-005 | SCAF-ART-005 | Artifact storage shall support rollback recovery. |
| SRD-SCAF-005 | SCAF-INNOV-001 | The platform shall support isolated experimental capability assets. |
| SRD-SCAF-005 | SCAF-INNOV-002 | Experimental assets shall support controlled verification. |
| SRD-SCAF-005 | SCAF-INNOV-003 | Experimental assets shall support promotion workflows. |
| SRD-SCAF-005 | SCAF-INNOV-004 | Experimental assets shall support isolated telemetry. |
| SRD-SCAF-005 | SCAF-INNOV-005 | Experimental assets shall support reversible rejection. |

---

# Appendix B — Baseline Closure Rules

1. No legacy requirement may be deleted from the V6 baseline without a supersession note.
2. Every V6 canonical requirement shall map to at least one TSD implementation section.
3. Every TSD implementation section shall map to at least one verification artifact.
4. Duplicate legacy IDs shall be resolved by source document and context, not by blind string matching.
5. Capability backlog items are formal V6 requirements, not optional notes.
6. Alignment review findings are accepted as V6 remediation requirements.
