# Fair Technical Review of the SaaS Factory TSD

Downloadable copy: [saas_factory_tsd_review_report.md](sandbox:/mnt/data/saas_factory_tsd_review_report.md)

## Executive summary

I reviewed the workspace copies of `SaaS_Factory_TSD.md`, `Pasted markdown.md`, `saas_factory_srd.md`, and `saas_factory_conops_vmodel.md`. The two markdown TSD files are substantively identical; I found no meaningful content differences between `SaaS_Factory_TSD.md` and `Pasted markdown.md`. The lowercase `saas_factory_tsd.md` referenced in earlier discussion was not present in the current workspace, so the review treats `SaaS_Factory_TSD.md` as the primary TSD source and `Pasted markdown.md` as a duplicate backup.

Bottom line: the TSD is a **good architecture narrative and a weak implementation-grade technical specification**. It does a solid job of expressing the platform’s governing ideas: single-kernel control, deterministic product assembly, bounded AI, verification-first execution, promotion gates, and rollback awareness. Those ideas line up well with the SRD and CONOPS. The problem is that the document stops too early. It does not yet define the actual interfaces, schemas, state models, evidence formats, operator contracts, or data structures needed for two engineering teams to build the same system and remain interoperable. In its current state, it is closer to an **early architecture design brief** than to a build-ready TSD.

The biggest blockers are not subtle. The traceability model is incomplete and internally inconsistent; major SRD categories remain unmapped. Core topology elements named in the TSD never receive their own technical sections. The document claims to define “technical interfaces required to implement” the platform, but it does not actually provide an interface catalog, schema set, ICD, component manifest format, or operation record format (`SaaS_Factory_TSD.md`, lines 13–22, 47–62, 453–461, 475–481, 547–569). The result is predictable: the architecture is understandable, but the implementation contract is still mostly implied.

As a governance document, the TSD is directionally strong. As an implementation baseline, it is not ready. The highest-value next move is to turn the current conceptual sections into **contractual technical artifacts**: an ICD, component manifest specification, data definition document, verification description document, and explicit operator-surface contracts.

| Dimension | Judgment | Severity of gap |
|---|---|---|
| Completeness | Broad concept coverage, missing critical implementation sections | High |
| Traceability | Incomplete and inconsistent | High |
| Technical correctness | Mostly sound, but some flow and boundary ambiguities | Medium |
| Implementation readiness | Not build-ready without interface and schema documents | High |
| Security and compliance | Strong intent, weak control design | High |
| Verification and governance | Good philosophy, weak execution detail | Medium |
| Observability and telemetry | Present as concept, under-specified as system contract | Medium |
| Upgrade and rollback safety | Good lifecycle intent, incomplete technical mechanism | Medium |
| CLI, UX, and operator surfaces | CLI-only and skeletal; Web and MCP not specified | High |
| Documentation quality | Readable and coherent, but too terse for a TSD | Medium |

## Source basis and version notes

This review is grounded only in the workspace files. I treated `SaaS_Factory_TSD.md` and `saas_factory_srd.md` as the primary sources, and used `saas_factory_conops_vmodel.md` to cross-check architectural intent and expected operational behavior.

| File | Role in review | Notes |
|---|---|---|
| `SaaS_Factory_TSD.md` | Primary TSD source | 585-line markdown TSD under review |
| `Pasted markdown.md` | Secondary TSD copy | Content-identical to `SaaS_Factory_TSD.md` |
| `saas_factory_srd.md` | Primary requirements baseline | Defines 142 explicit SRD requirements across GEN, ARC, KRN, LAB, CMP, DOM, AGT, VER, SEC, TEL, UI, UPG, DAT, and NFR categories |
| `saas_factory_conops_vmodel.md` | Intent and operational cross-check | Useful for validating lifecycle, governance, operator surfaces, and recovery model |

The SRD is structurally clean and requirement-rich. It defines 142 explicit requirements in table form across 14 categories (`saas_factory_srd.md`, lines 75–311). The TSD defines 14 technical specification IDs across kernel, verification, lab, domain, AI, data, telemetry, upgrade, security, and CLI sections (`SaaS_Factory_TSD.md`, lines 97–569). That is not inherently a problem, but it raises the burden on traceability. The TSD must either map each broad section precisely to many SRD requirements, or explicitly state what remains deferred. Right now it does neither.

A quantitative traceability pass shows the issue clearly. Using the section-level “Maps To” declarations in the TSD, the document explicitly covers **89 of 142** SRD requirements. **53 SRD requirements remain unmapped**. The highest uncovered clusters are Architecture, Components, General platform behavior, NFRs, and Operator Surfaces. That is why the TSD currently feels conceptually aligned but operationally unfinished.

## What the documents get right

The documents share a consistent systems view. The CONOPS describes the platform as a governed software manufacturing system with a single kernel, multiple operator surfaces, bounded AI, verification gates, and snapshot-backed rollback (`saas_factory_conops_vmodel.md`, lines 8–28, 124–156, 193–218, 356–370, 549–557). The SRD then expresses that vision as requirements, and the TSD preserves that core structure in its topology and subsystem chapters (`saas_factory_srd.md`, lines 40–49, 96–105, 113–124; `SaaS_Factory_TSD.md`, lines 38–96, 97–572). That cross-document consistency is a real strength.

The architecture concept is also good. Routing CLI, Web, and MCP through a single Kernel API is the right high-level move for consistency, auditing, governance, and deterministic control (`SaaS_Factory_TSD.md`, lines 43–55, 72–92). The TSD’s decomposition into blueprint, composition, scaffold, verification, promotion, snapshot, registry, telemetry, and domain assets is directionally sound and fits the SRD’s category structure.

The governance posture is stronger than average for an early design. AI is not treated as an all-powerful builder. The TSD explicitly forbids direct filesystem access, direct Git mutation, registry mutation, and direct promotion execution, and it routes agent behavior through plan, verify, approval, and apply stages (`SaaS_Factory_TSD.md`, lines 387–409). That lines up well with the CONOPS human gate and contract-validation concept (`saas_factory_conops_vmodel.md`, lines 203–217).

The TSD also gets one important thing culturally right: it treats rollback and verification as first-class concerns rather than afterthoughts. The presence of a verification engine, hardness profiles, snapshot manager in topology, telemetry categories, and an explicit upgrade/rollback section all show the right instincts (`SaaS_Factory_TSD.md`, lines 47–55, 257–307, 467–522). Many documents never even get that far.

## Detailed assessment by dimension

**Completeness**

The TSD includes purpose, topology, subsystem overviews, a few flows, and small examples. That is enough to communicate intent. It is not enough to serve as a full TSD. The document has no explicit scope section, no assumptions or dependencies section, no interface catalog, no deployment model, no environment matrix, no configuration model, no error taxonomy, no concurrency model, no repository/module layout, and no glossary. It also lacks dedicated technical sections for named topology elements such as Kernel API, Promotion Engine, Snapshot Manager, Line Recipes, and Web/MCP operator surfaces (`SaaS_Factory_TSD.md`, lines 13–22, 47–62, 76–92, 547–569). That is a major completeness gap because those are not side topics; they are part of the core architecture.

**Severity:** High

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Add missing TSD core sections: scope, assumptions, external/internal interfaces, deployment/runtime model, error model, configuration model, and glossary | Moderate |
| P2 | Add dedicated technical chapters for Kernel API, Promotion Engine, Snapshot Manager, Web Control Plane, MCP layer, and Line Recipes | Moderate |
| P3 | Add an appendix identifying intentionally deferred items so absence does not masquerade as completion | Quick |

**References:** `SaaS_Factory_TSD.md`, lines 13–22, 38–96, 47–62, 545–569.

**Traceability**

This is the weakest part of the current package. The top-level traceability table in the TSD is incomplete and internally inconsistent with the section-level mappings. The table under “Traceability Model” lists only five TSD IDs (`TSD-KRN-001`, `TSD-KRN-002`, `TSD-AGT-001`, `TSD-VER-001`, `TSD-DOM-001`) and omits the other nine TSD IDs entirely (`SaaS_Factory_TSD.md`, lines 26–34). Worse, the content is wrong in at least two places. `TSD-KRN-001` is shown as mapping to `SRD-KRN-001` and `SRD-KRN-003`, but its own section actually maps to `SRD-KRN-001`, `SRD-KRN-002`, and `SRD-ARC-001` (`SaaS_Factory_TSD.md`, lines 28–34, 99–105). `TSD-KRN-002` is shown as mapping to `SRD-KRN-004` and `SRD-CMP-006`, but the section itself maps to `SRD-KRN-003`, `SRD-CMP-006`, and `SRD-VER-002` (`SaaS_Factory_TSD.md`, lines 28–34, 155–161). That is not a formatting issue; it is a traceability integrity problem.

At requirement level, 53 of 142 SRD requirements have no explicit TSD mapping. Entire categories are largely or entirely uncovered: Architecture (9 unmapped), Components (9 unmapped), General platform behaviors (9 unmapped), NFRs (9 unmapped), and most Operator Surface requirements (9 unmapped). Some of these are partially implied by topology or wording, but “implied” is not traceability.

**Severity:** High

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Replace the current traceability table with a requirement-level matrix: `SRD requirement -> TSD section -> interface/schema -> verification artifact` | Moderate |
| P2 | Fix the immediate mapping errors in TSD §2 so the top summary matches the section-level maps | Quick |
| P3 | Add reverse traceability from each TSD section to verification procedures and operational evidence | Moderate |

**References:** `SaaS_Factory_TSD.md`, lines 26–34, 99–105, 155–161; `saas_factory_srd.md`, lines 75–311.

**Technical correctness**

The major architectural choices look technically reasonable. A single kernel with blueprint, compose, scaffold, verify, promote, and snapshot responsibilities is consistent with the SRD and CONOPS (`saas_factory_conops_vmodel.md`, lines 136–156; `SaaS_Factory_TSD.md`, lines 47–55). The issue is not that the architecture is obviously wrong; the issue is that key technical boundaries are still too blurry.

Several topology elements are named but never technically specified. `Promotion Engine`, `Snapshot Manager`, `Line Recipes`, `Kernel API`, and `Verification Profiles` all appear in the topology (`SaaS_Factory_TSD.md`, lines 47–62), but none receive a dedicated technical definition. That makes the decomposition look more complete than it is. The upgrade flow also falls short of the operational picture in CONOPS. The CONOPS shows `Plan -> Snapshot -> Dry Run -> Apply -> Verify -> Promote`, with rollback triggered from verification (`saas_factory_conops_vmodel.md`, lines 483–495). The TSD compresses this to `Plan -> Snapshot -> Apply -> Verify -> Rollback` (`SaaS_Factory_TSD.md`, lines 502–515), dropping explicit dry-run and promotion states. That is a meaningful lifecycle mismatch.

The verification model is also narrower than the CONOPS. CONOPS required gates include schema, determinism, snapshot, security, telemetry, audit, upgrade, and rollback (`saas_factory_conops_vmodel.md`, lines 397–408). The TSD verification table only lists contract, security, dependency, telemetry, deployment, upgrade, and rollback (`SaaS_Factory_TSD.md`, lines 267–277). Schema validation is only implied inside Blueprint Engine; audit and snapshot gates are missing as first-class gates; tenant isolation and build verification appear in the CONOPS verification concept but not in the TSD verification types (`saas_factory_conops_vmodel.md`, lines 419–425). There may be no actual design contradiction here, but there is boundary ambiguity about what is verified where.

**Severity:** Medium

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Add technical sections for every topology element currently named but unspecified | Moderate |
| P2 | Publish one authoritative lifecycle sequence and gate ownership model, then align TSD and CONOPS to it | Moderate |
| P3 | Normalize terminology around `verification profile` versus `hardness profile` and specify their exact relationship | Quick |

**References:** `SaaS_Factory_TSD.md`, lines 47–62, 127–131, 267–307, 502–515; `saas_factory_conops_vmodel.md`, lines 397–408, 412–425, 483–495.

**Implementation readiness**

This is where the document is furthest from completion. The TSD talks about interfaces and runtime behavior, but almost all interface-level detail is missing. The JSON and YAML snippets are illustrative only. They do not define schemas, required fields, optional fields, validation rules, versioning strategy, or backward-compatibility rules (`SaaS_Factory_TSD.md`, lines 113–133, 192–201, 293–301, 356–366, 475–481). There is no API definition for `CreateBlueprint`, `ComposeComponents`, `ScaffoldProduct`, `RunVerificationProfile`, `PromoteToVerified`, or `Rollback`, even though the CONOPS names those as kernel-owned services (`saas_factory_conops_vmodel.md`, lines 138–147).

The absence of a component manifest/contract specification is the single most important implementation gap. The SRD makes components central and requires explicit contracts, boundaries, extension points, version identifiers, provider abstraction, verification binding, telemetry binding, upgrade policies, and rollback compatibility (`saas_factory_srd.md`, lines 149–158). The TSD does not specify the manifest format or contract grammar that would make those requirements real. Without that document, the composition engine cannot be built in a stable or interoperable way.

The registry specification is similarly too thin for implementation. A five-row collection list is not a data model (`SaaS_Factory_TSD.md`, lines 453–461). There is no schema for operation records, snapshots, promotion history, rollback history, lineage graphs, or immutable identifiers, even though the SRD requires all of those (`saas_factory_srd.md`, lines 285–294).

**Severity:** High

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Create an ICD for all kernel and operator-surface interfaces | Large |
| P2 | Create a Component Manifest Specification defining contracts, boundaries, dependencies, provider adapters, verification bindings, telemetry bindings, and upgrade policy hooks | Large |
| P3 | Create a DDD covering blueprint schema, composition plans, operation records, snapshots, verification evidence, and lineage models | Large |

**References:** `SaaS_Factory_TSD.md`, lines 13–22, 113–133, 192–201, 453–461, 475–481, 556–562; `saas_factory_srd.md`, lines 149–158, 285–294; `saas_factory_conops_vmodel.md`, lines 138–147, 323–339, 462–474.

**Security and compliance**

The document uses the right words but does not yet define the mechanisms. The verification engine says “ASVS/SSDF checks,” the hardness profile includes `encrypted-storage`, `audit-logging`, `tenant-isolation`, and `signed-operation-records`, the domain profile example includes `HIPAA`, and architectural memory uses “HIPAA-safe” as an example (`SaaS_Factory_TSD.md`, lines 271–277, 293–301, 356–366, 433–440). That shows awareness. It does not amount to a security architecture or compliance design.

What is missing is the part that matters: trust boundaries, threat model, agent trust model, operator identity model, artifact signing flow, key management, secret storage and injection, audit-log chaining or immutability mechanism, registry encryption mechanism, authorization model for promotion and rollback, tenancy enforcement points, and data-classification rules for PHI. The TSD’s security section is just a four-row table (`SaaS_Factory_TSD.md`, lines 534–541). That is too abstract to implement and far too abstract to support a HIPAA-adjacent claim.

The honest assessment is this: the current TSD can support a future **HIPAA-oriented technical control set**, but it does **not** support a credible claim of HIPAA readiness or compliance. At present, “HIPAA” is a label in the examples, not a mapped control framework inside the design.

**Severity:** High

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Add a threat model and trust-boundary view covering operator surfaces, kernel, registry, telemetry, and generated products | Moderate |
| P2 | Define concrete security mechanisms for authN, authZ, secrets, signing, encryption, audit integrity, and tenant isolation | Large |
| P3 | Add a technical control mapping appendix for high-sensitivity profiles such as `hipaa-medium`; keep it explicitly scoped to technical controls and evidence | Moderate |

**References:** `SaaS_Factory_TSD.md`, lines 128–131, 271–277, 293–301, 356–366, 433–440, 534–541; `saas_factory_srd.md`, lines 217–226; `saas_factory_conops_vmodel.md`, lines 299–310, 521–533.

**Verification and governance**

Conceptually, this is one of the stronger areas. The TSD clearly prefers governed execution over free-form generation. The Innovation Lab has a lifecycle and promotion gates (`SaaS_Factory_TSD.md`, lines 323–342). AI execution is bounded and passes through plan, verify, approve, apply (`SaaS_Factory_TSD.md`, lines 394–409). Hardness profiles can block promotion on failure (`SaaS_Factory_TSD.md`, lines 303–307). Architectural memory introduces intent, invariants, failure history, and anti-patterns (`SaaS_Factory_TSD.md`, lines 422–440). All of that is smart and consistent with the CONOPS governance model.

The downside is that none of the governance machinery is fully operationalized. There is no gate catalog with required inputs, tools, pass/fail thresholds, evidence outputs, or waiver handling. There is no approval model defining who can approve what, under which conditions, with what audit record. There is no replay format for deterministic reproduction of AI-assisted changes. There is no provenance treatment for agent context, prompt version, memory snapshot, or model choice. Those absences matter because the SRD explicitly requires auditable AI events, contract validation, human approval, bounded execution, and deterministic replay (`saas_factory_srd.md`, lines 183–192).

**Severity:** Medium

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Create a VDD that defines every gate, its inputs, tools, thresholds, evidence, and failure semantics | Large |
| P2 | Add an AI governance appendix specifying session identity, provenance, approval records, replay inputs, and bounded-execution policy | Moderate |
| P3 | Bind each SRD governance requirement to at least one concrete test or audit artifact | Moderate |

**References:** `SaaS_Factory_TSD.md`, lines 265–307, 321–342, 387–440, 575–584; `saas_factory_srd.md`, lines 183–192; `saas_factory_conops_vmodel.md`, lines 203–217, 397–408, 412–433.

**Observability and telemetry**

The telemetry story is present, but only at the slogan-and-example level. The TSD provides one event example and five broad categories (`SaaS_Factory_TSD.md`, lines 473–490). The SRD, meanwhile, requires lifecycle telemetry, operation telemetry, verification telemetry, upgrade telemetry, rollback telemetry, structured event schemas, OpenTelemetry-compatible semantics, component-level telemetry, agent activity telemetry, and retention policies (`saas_factory_srd.md`, lines 234–243). The gap between those two things is large.

What is missing is the operational contract: required event fields, schema versioning, resource naming, trace/span/correlation strategy, actor identity, tenant tagging, sensitivity marking, redaction rules, aggregation rules, retention classes, and linkage between telemetry and operation history. The CONOPS says every action becomes an auditable operation and even shows an example operation record with actor, command, dry-run flag, and planned changes (`saas_factory_conops_vmodel.md`, lines 458–475). The TSD does not turn that into a formal schema.

**Severity:** Medium

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Define a telemetry schema catalog and an operation-record schema, including required identifiers and OTel field mapping | Moderate |
| P2 | Add retention, redaction, and sensitivity-class rules for logs, traces, metrics, and audit events | Moderate |
| P3 | Specify how telemetry correlates to snapshots, verification runs, approvals, and rollbacks | Moderate |

**References:** `SaaS_Factory_TSD.md`, lines 467–490; `saas_factory_srd.md`, lines 234–243; `saas_factory_conops_vmodel.md`, lines 447–475, 500–517.

**Upgrade and rollback safety**

This section has the right instinct and the wrong granularity. A planned sequence of snapshot, apply, verify, and rollback is good (`SaaS_Factory_TSD.md`, lines 502–522). The problem is that the TSD does not define the transaction boundaries that make rollback safe in practice. There is no snapshot format, no restore-validation protocol, no partial-failure model, no idempotency rules, no concurrency/locking model, no compatibility matrix, and no stated order-of-operations for multi-component upgrades.

The mismatch with CONOPS also matters. The CONOPS explicitly inserts a Dry Run before Apply and includes Promote after successful verification (`saas_factory_conops_vmodel.md`, lines 483–495). The TSD upgrade flow omits both. Separately, the registry collections do not explicitly include promotion or rollback history, even though the SRD requires both (`saas_factory_srd.md`, lines 289–290; `SaaS_Factory_TSD.md`, lines 455–461). Those details are what turn “rollback-safe” from aspiration into system behavior.

**Severity:** Medium

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Define snapshot object model, mutation boundaries, restore semantics, and idempotency rules | Moderate |
| P2 | Align upgrade lifecycle across CONOPS and TSD, explicitly including dry-run, promote, and rollback verification | Moderate |
| P3 | Extend the state model and registry design to include promotion history, rollback history, and restore validation evidence | Moderate |

**References:** `SaaS_Factory_TSD.md`, lines 453–461, 500–522; `saas_factory_srd.md`, lines 268–277, 285–294; `saas_factory_conops_vmodel.md`, lines 483–495, 549–557.

**CLI, UX, and operator surfaces**

This gap is larger than it first appears. The system topology clearly includes CLI, Web Control Plane, and MCP / Agent Layer (`SaaS_Factory_TSD.md`, lines 43–45, 72–74). The SRD requires all operator surfaces to use shared kernel services and expose operation history, diff visibility, snapshot history, verification results, rollback actions, and promotion workflows (`saas_factory_srd.md`, lines 251–260). The CONOPS reinforces that expectation (`saas_factory_conops_vmodel.md`, lines 437–453). But the TSD’s actual UI content is only a small CLI subsection with five example commands and four behavior bullets (`SaaS_Factory_TSD.md`, lines 547–569).

That means the TSD does not currently specify the web control plane at all, does not specify the MCP layer at all, and does not even fully specify the CLI. There are no command grammars, flag contracts, response schemas, error codes, interaction patterns, approval flows, diff formats, or history/snapshot views. For a platform that makes operator transparency a first-class concept, that is a major omission.

**Severity:** High

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Expand the CLI spec into a real interface contract with commands, arguments, output JSON schemas, error codes, and exit-code semantics | Moderate |
| P2 | Add Web Control Plane and MCP technical sections, including authentication, authorization, workflow state, and shared kernel-call model | Large |
| P3 | Define operator transparency artifacts: diff model, approval record, run-history view, snapshot browser, verification evidence view | Moderate |

**References:** `SaaS_Factory_TSD.md`, lines 43–45, 72–74, 547–569; `saas_factory_srd.md`, lines 251–260; `saas_factory_conops_vmodel.md`, lines 437–475.

**Documentation quality**

The TSD is readable. The structure is logical, the diagrams are helpful, and the examples are easy to follow. That matters. If this document were purely an architectural briefing deck in markdown form, it would be effective.

The quality problem is not readability; it is specification depth. The document often gives a noun list where a TSD should give a contract. “Telemetry categories,” “security layers,” “registry collections,” and “generated artifacts” are examples (`SaaS_Factory_TSD.md`, lines 244–250, 453–461, 484–490, 534–541). Those sections are fine as section openers, but they cannot be the section endpoint. Terminology also needs tightening. `verification profile`, `hardness profile`, `verification engine`, and `verification configs` are all used, but their boundaries are not sharply defined (`SaaS_Factory_TSD.md`, lines 127–131, 249–250, 254–307). The document also starts with two H1 titles, which is minor but suggests formatting immaturity rather than a controlled specification baseline (`SaaS_Factory_TSD.md`, lines 1–3).

**Severity:** Medium

| Priority | Recommendation | Effort |
|---|---|---|
| P1 | Standardize terminology and add a glossary for core factory terms | Quick |
| P2 | Replace summary-list sections with normative subsections that define schema, behavior, and constraints | Moderate |
| P3 | Add version history, decision log, and open-issues appendix to support change control | Quick |

**References:** `SaaS_Factory_TSD.md`, lines 1–3, 127–131, 244–250, 453–461, 484–490, 534–541.

## Canonical checklist and traceability tables

The table below compares the current TSD against a practical, canonical TSD checklist for a system like this.

| Canonical TSD item | Status | Current evidence in TSD | Review note |
|---|---|---|---|
| Document control | Present | Lines 5–7 | Basic metadata exists |
| Purpose and derivation | Present | Lines 11–22 | Clear intent and source lineage |
| Scope and assumptions | Partial | Purpose exists; no assumptions section | Scope is implied, not explicit |
| System context/topology | Present | Lines 38–93 | Strong conceptual topology |
| Architectural principles/constraints | Partial | Lines 144–149, 575–584 | Principles exist, but not linked to design rules |
| Subsystem decomposition | Present | Lines 97–569 | Major subsystems named and roughly described |
| Runtime flows/state models | Partial | Lines 169–180, 229–242, 325–333, 396–409, 504–515 | Some flows exist, but not full lifecycle/state ownership |
| Interface catalog | Missing | None | No API inventory or endpoint catalog |
| Message and payload schemas | Partial | Lines 113–133, 192–201, 293–301, 356–366, 475–481 | Example snippets are not contract-level schemas |
| Component manifest/contract model | Missing | None | Biggest implementation gap |
| Data model and persistence design | Partial | Lines 453–461 | Collection list only; no schema or lifecycle |
| Deployment/runtime environment | Missing | None | Generated descriptors mentioned, not specified |
| Configuration model | Missing | None | No parameter/config source-of-truth model |
| Error handling and failure semantics | Partial | Lines 517–522 | Failure bullets only; no taxonomy or retry/compensation rules |
| Security architecture | Partial | Lines 260–261, 293–301, 534–541 | Intent present, mechanisms absent |
| Observability architecture | Partial | Lines 467–490 | Event example present, schema and retention absent |
| Verification procedures and evidence | Partial | Lines 267–307 | Gate types exist, but no procedures or evidence model |
| Upgrade/migration/rollback design | Partial | Lines 496–522 | Useful flow, incomplete mechanics |
| Operator surface specification | Partial | Lines 547–569 | CLI skeletal; Web/MCP missing |
| NFR design response | Missing | None beyond NFR-010 linkage | No performance, scale, availability, or concurrency treatment |
| Operations/admin/runbooks | Missing | None | No maintenance, backup, or incident procedures |
| Glossary/acronyms/open issues | Missing | None | Terminology still loose |
| Traceability matrix | Partial | Lines 26–34 and section-level maps | Incomplete and inconsistent |

Expanded section-level TSD-to-SRD traceability follows.

| TSD ID | TSD section | Explicit SRD mapping in section | Review note |
|---|---|---|---|
| TSD-KRN-001 | Blueprint Engine (`SaaS_Factory_TSD.md`, lines 97–149) | SRD-KRN-001, SRD-KRN-002, SRD-ARC-001 | Section-level mapping disagrees with top matrix |
| TSD-KRN-002 | Composition Engine (lines 153–202) | SRD-KRN-003, SRD-CMP-006, SRD-VER-002 | Top matrix lists the wrong kernel requirement |
| TSD-KRN-003 | Scaffold Engine (lines 206–250) | SRD-KRN-004, SRD-KRN-010, SRD-UPG-003 | Missing from top matrix entirely |
| TSD-VER-001 | Verification Engine (lines 254–277) | SRD-VER-001..010, SRD-SEC-001..010 | Top matrix omits the SEC coverage |
| TSD-VER-002 | Hardness Profiles (lines 281–307) | SRD-VER-010, SRD-SEC-001, SRD-NFR-010 | Missing from top matrix entirely |
| TSD-LAB-001 | Innovation Lab (lines 311–342) | SRD-LAB-001..010 | Missing from top matrix entirely |
| TSD-DOM-001 | Domain Profiles (lines 346–375) | SRD-DOM-001..010 | Present in top matrix |
| TSD-AGT-001 | AI Governance (lines 379–409) | SRD-AGT-001..010 | Present in top matrix |
| TSD-AGT-002 | Architectural Memory (lines 413–440) | SRD-AGT-007, SRD-AGT-008 | Missing from top matrix entirely |
| TSD-DAT-001 | Registry Specifications (lines 445–461) | SRD-DAT-001..010 | Missing from top matrix entirely |
| TSD-TEL-001 | Telemetry Specifications (lines 465–490) | SRD-TEL-001..010 | Missing from top matrix entirely |
| TSD-UPG-001 | Upgrade and Rollback (lines 494–522) | SRD-UPG-001..010 | Missing from top matrix entirely |
| TSD-SEC-001 | Security Specifications (lines 526–541) | SRD-SEC-001..010 | Missing from top matrix entirely |
| TSD-UI-001 | CLI Specifications (lines 545–569) | SRD-UI-001, SRD-GEN-006 | Missing from top matrix entirely |

The unmapped SRD set is large enough to deserve its own table.

| SRD category | Unmapped requirements | Why this matters |
|---|---|---|
| General | SRD-GEN-001..005, SRD-GEN-007..010 | Platform-wide behaviors are described conceptually but not technically implemented or traced |
| Architecture | SRD-ARC-002..010 | Single-kernel intent is covered, but layered separation, mutation control, isolation, snapshots, catalog versioning, provider extensibility, and domain specialization are not explicitly traced |
| Kernel | SRD-KRN-005..009, SRD-KRN-011..012 | Verification execution, promotion workflows, operation history, rollback, plan/apply mode, and invalid-graph rejection are under-traced or only implicit |
| Components | SRD-CMP-001..005, SRD-CMP-007..010 | No manifest/contract specification for the platform’s core compositional unit |
| Operator surfaces | SRD-UI-002..010 | Web control plane, MCP orchestration, shared service behavior, history/diff/snapshot/verification/rollback/promotion visibility are not specified |
| Non-functional | SRD-NFR-001..009 | Determinism, replayability, scalability, extensibility, maintainability, observability, recoverability, modular deployment, and long-term compatibility lack technical treatment |

In short: the current TSD explicitly maps only a little over sixty percent of the SRD requirement set. That is not fatal for a draft, but it is too weak for a baseline implementation document.

## Remediation roadmap, next documents, and risk register

The remediation order should be driven by leverage. Fix the artifacts that make independent implementation possible before polishing narrative detail.

```mermaid
timeline
    title Recommended remediation sequence
    Week 1 : Repair TSD traceability table and section-level mapping integrity
           : Freeze core terminology and glossary
    Week 2 : Publish ICD skeleton for kernel, CLI, Web, and MCP interfaces
           : Publish Component Manifest Specification skeleton
    Week 3 : Publish DDD for blueprint, composition plan, operation record, snapshot, and verification evidence schemas
    Week 4 : Publish VDD with gate catalog, thresholds, evidence, and replay rules
    Week 5 : Add security architecture, trust boundaries, signing, secrets, and tenant-isolation design
    Week 6 : Expand operator surfaces, rollout approval workflows, and transparency artifacts
    Week 7+ : Backfill NFR design, deployment model, operations/runbooks, and architecture decisions
```

Actionable next steps, in the order I would execute them, are straightforward.

1. **Repair traceability first.** Fix the incorrect top-level mappings and create a requirement-level trace matrix. Until this is done, every other refinement risks drifting from the SRD.
2. **Define the communication language of the factory.** Produce the ICD and Component Manifest Specification together. Those two documents turn the factory from idea into interoperable system.
3. **Define the data model.** Produce a DDD for blueprints, plans, runs, snapshots, evidence, and lineage. Right now the registry is only a five-row concept table.
4. **Operationalize verification.** Produce a VDD that says exactly what each gate consumes, emits, and enforces.
5. **Harden security honestly.** Add threat model, trust boundaries, key/signing model, secret handling, and tenant-isolation enforcement points before using HIPAA-flavored labels too aggressively.
6. **Specify the operator experience.** The platform is multi-surface by requirement; the TSD must stop pretending that CLI alone is enough.
7. **Backfill NFR and operations detail.** Determinism, replayability, concurrency, recoverability, modular deployment, and runbook behavior still need concrete design responses.

The next-document checklist should look like this.

| Document | Purpose | Priority |
|---|---|---|
| ICD | Defines kernel APIs, operator-surface interfaces, message contracts, response schemas, error codes, and approval/operation protocols | Critical |
| CMP | Defines component manifest format, contracts, boundaries, dependencies, provider adapters, bindings, and lifecycle metadata | Critical |
| DDD | Defines data structures and persistence for blueprints, plans, runs, snapshots, evidence, lineage, and registry records | High |
| VDD | Defines verification gates, tools, evidence, thresholds, replay rules, waivers, and promotion criteria | High |
| OPS | Defines runbooks, backup/restore, incident response, approval operations, routine maintenance, and change procedures | High |
| ADD | Captures major architectural decisions, trade-offs, and rationale to prevent silent drift | Medium |
| STD | Defines coding, packaging, contribution, naming, schema-versioning, and testing standards for components and kernel code | Medium |

The top five risks are below.

| Risk | Consequence | Likelihood | Mitigation |
|---|---|---|---|
| Interface ambiguity between teams | Parallel implementations will diverge and become non-interoperable | High | Publish ICD and CMP immediately |
| Requirement loss due to weak traceability | SRD obligations will silently disappear during implementation | High | Create requirement-level trace matrix and connect it to VDD |
| Compliance overstatement | Teams may assume HIPAA/security readiness that the design does not actually support | Medium | Add explicit threat model and technical control mapping; avoid premature compliance claims |
| Rollback failure under partial mutation | “Rollback-safe” promise may fail in real upgrade scenarios | Medium | Define snapshot semantics, transaction boundaries, idempotency, and restore validation |
| Surface drift between CLI, Web, and MCP | Operator behavior and audit records will become inconsistent across surfaces | High | Put all surfaces behind the same ICD and operation-record model |

The candid verdict is simple: **the TSD is good enough to align architects, but not good enough to guide implementation without major interpretation.** If the goal is to start building now, the missing documents are not optional polish. They are the real specification.