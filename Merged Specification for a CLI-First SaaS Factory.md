# Merged Specification for a CLI-First SaaS Factory

## Executive summary

The two uploaded documents already converge on the right core idea: one factory kernel, one component catalog, one assembly-line model, and two operator surfaces that must behave consistently, transparently, and audibly. The first document defines the factory as a monorepo with schemas, components, artifacts, kernel services, streams, hardness profiles, traceability, knowledge capture, deploy providers, and shared CLI/web operator surfaces. The second document strengthens that model by making transparent execution non-negotiable: every meaningful action becomes an operation record, supports dry-run planning, exposes file-level changes and diffs, and keeps agent actions visible instead of magical. fileciteturn3file0 fileciteturn3file1

The strongest architectural framing for this effort is not “many factories,” but a **software product line**: a family of related products built from a common, managed set of core assets in a prescribed way. That framing matters because it keeps you from multiplying factory abstractions before you have a strong reusable asset base. It also matches the business outcome you want: faster time-to-ship, controlled variability, and repeatable product assembly. citeturn7view7turn0search4

The correct runtime shape is a **hexagonal kernel** with **multiple operator adapters**. Your CLI, web control plane, and future MCP/agent integration should all call the same kernel services. AWS’s guidance is directly relevant here: hexagonal architecture isolates business logic from infrastructure, allows multiple client types to use the same domain logic, and makes adapters replaceable without rewriting the core. That is exactly what your factory needs because the CLI is not a temporary draft and the web UI is not a separate system; both are surfaces over the same kernel. citeturn10view0

For scope, the right v1 is narrower than your long-term ambition. The factory should first produce **web SaaS products**, while also exposing its own **operator CLI** and **web control plane**. Desktop and game targets should be deferred until you have a stable runtime-family abstraction, because even Electron alone introduces a different, Chromium-derived multi-process runtime model and IPC concerns that are not just “web with another shell.” citeturn2search3turn2search11

For component priority, do **tenant context, authentication abstraction, membership/RBAC, audit logging, and entitlements** before billing. AWS’s SaaS Lens treats binding user identity to tenant identity as foundational to SaaS, while Microsoft’s multitenant identity guidance recommends keeping authentication in managed identity systems and handling tenant-specific authorization data in the application tier when appropriate. Stripe’s billing guidance then makes clear why billing comes later: subscriptions are asynchronous, webhooks must be verified, event delivery can retry and arrive out of order, and duplicate handling is mandatory. citeturn7view0turn5view0turn5view1turn6view1turn6view0turn14view0turn14view1

The merged specification below therefore does five things. It defines the vocabulary, makes the kernel lifecycle explicit, decomposes each major process into verifiable steps, provides a concrete CLI-first runbook and matching HTTP control plane, and adds governance rules grounded in SSDF, ASVS, OpenTelemetry, Backstage-style scaffolding, npm workspaces, Node package exports, SemVer, AWS/Azure SaaS guidance, and Stripe operational requirements. citeturn16view0turn16view1turn7view2turn7view3turn7view4turn7view5turn15view2turn12view0

## What the merged specification is

This merged specification treats the factory as a **product-line operating system** for software creation. In that model, the factory kernel owns normalization, planning, materialization, verification, promotion, history, and rollback. The component catalog owns reusable capabilities. Line recipes own sequencing. Operator surfaces own usability. Generated products own their downstream business code after scaffold. This preserves the uploaded docs’ boundaries while replacing vague “factory” thinking with a tighter technical model. fileciteturn3file0 fileciteturn3file1 citeturn7view7turn10view0

The decomposition method used throughout this report is deliberate: every process is specified as an **executable contract** with a purpose, input contract, output artifact, preconditions, postconditions, verification checks, telemetry, and failure modes. That is the right level of rigor for your use case because the main thing that currently makes the effort feel lost is not lack of ideas; it is lack of stable boundaries between ideas, actions, and evidence. Backstage’s template model is a useful precedent here because it keeps scaffolding definitions small and declarative: metadata, inputs, and actions executed by a scaffolding service. citeturn7view4

The architecture should look like this:

```mermaid
flowchart TB
  subgraph Operator Surfaces
    CLI[CLI]
    WEB[Web control plane]
    MCP[MCP agents]
  end

  subgraph Factory Kernel
    AUTHZ[Operator auth and authorization]
    OPS[Operation recorder]
    BP[Blueprint service]
    CMP[Composition service]
    SCF[Scaffold service]
    VER[Verification service]
    PRM[Promotion service]
    HIS[History and rollback service]
  end

  subgraph Factory Assets
    REC[Line recipes]
    CAT[Component catalog]
    ART[Artifacts and materializers]
    HRD[Hardness and verification profiles]
    SCH[Schemas and vocabulary]
  end

  subgraph Factory State
    REG[Registry]
    TEL[Telemetry]
    RUN[Run snapshots]
  end

  subgraph Product Outputs
    PROD[Generated products]
  end

  CLI --> AUTHZ
  WEB --> AUTHZ
  MCP --> AUTHZ
  AUTHZ --> OPS
  OPS --> BP --> CMP --> SCF --> VER --> PRM
  OPS --> HIS
  BP --> SCH
  CMP --> REC
  CMP --> CAT
  SCF --> ART
  VER --> HRD
  OPS --> REG
  OPS --> TEL
  SCF --> RUN
  SCF --> PROD
  VER --> PROD
  PRM --> REG
  HIS --> RUN
  HIS --> REG
```

This is also the right place to rationalize the repository. npm workspaces are explicitly designed to manage multiple packages from one top-level root package, with workspace packages auto-symlinked during install. Node’s package `exports` field then lets each contract package define its public interface and hide internal entry points, which is exactly what you want for contracts and stable upgrade boundaries. citeturn7view5turn15view2turn15view1

A minimal repo layout for the merged spec should be:

```text
my-saas-factory/
  apps/
    factory-web/
      src/
      package.json
  definitions/
    schemas/
      product.blueprint.schema.json
      component.manifest.schema.json
      line.recipe.schema.json
      verification.profile.schema.json
      operation.record.schema.json
    hardness/
      saas-web.hardness.json
      console-app.hardness.json
    telemetry/
      events.json
      attributes.json
    vocabulary.md
  factory/
    kernel/
      services/
        create-blueprint.ts
        validate-blueprint.ts
        compose-components.ts
        scaffold-product.ts
        run-verification.ts
        promote-to-verified.ts
        inspect-run-history.ts
        rollback.ts
      registry/
      telemetry/
      history/
    operator-cli/
      mfg.ts
    operator-api/
      routes/
  packages/
    contracts/
      auth/
      billing/
      rbac/
      tenancy/
      audit/
      entitlements/
    components/
      auth-none/
      auth-jwt-builtin/
      auth-auth0/
      rbac-basic/
      billing-stripe/
      email-postmark/
      deploy-local-dev/
  configs/
    apps/
      todo/
        product.blueprint.json
        app.stack.json
        line.recipe.json
        verification.profile.json
  products/
    todo/
  runs/
    RUN-2026-05-20-0001/
      component-plan.json
      scaffold-report.json
      verification-report.json
      snapshot/
  state/
    registry/
      operations/
      verified-products.json
      build-history.json
    telemetry/
```

Cloud handling should stay provider-neutral in the kernel and recipe layers. The uploaded requirements already point in the right direction: local dev, local Docker, internal VM/Unraid-style targets, and external PaaS providers are first-class deploy providers; Kubernetes is later, not day-one default. fileciteturn3file0

## Core definitions

### Component

A **component** is a reusable, factory-managed capability unit that can be selected by the composer and materialized into a product. In this merged spec, a promoted component is not “just a folder” and not “just some code.” It is the combination of a stable contract, a manifest, one or more provider adapters, materializers, a verification profile, telemetry conventions, and an upgrade policy. That is directly consistent with the uploaded requirements. fileciteturn3file0

A short example is the `auth` component family. The capability is “authentication.” The contract package defines what product code can rely on. The provider adapters implement it in concrete ways such as `auth-jwt-builtin`, `auth-auth0`, or `auth-none`. The materializers write the product-local glue files. The verification profile proves that the assembled auth behavior is acceptable.

```mermaid
flowchart LR
  B[Blueprint capability request] --> C[Component family auth]
  C --> K[Contract package]
  C --> M[Manifest]
  C --> A[Provider adapters]
  C --> G[Materializers]
  C --> V[Verification profile]
  C --> T[Telemetry contract]
```

### Provider adapter

A **provider adapter** is a concrete implementation of a component capability behind a stable contract. This is the “which supplier part fits the same mounting points” idea from your car analogy. AWS’s ports-and-adapters guidance and OpenFeature’s provider model both support this distinction: the port or contract stays stable while adapters/providers implement the concrete technology, and a missing provider can validly no-op with default behavior. citeturn10view0turn6view3

A short example is `billing-stripe`. The capability is billing. The provider is Stripe. The billing contract stays stable while the Stripe adapter handles customer creation, subscriptions, webhook verification, retries, dedupe, and entitlement state transitions.

```mermaid
flowchart LR
  Contract[Billing contract] --> Port[charge createSubscription handleWebhook]
  A1[billing-stripe] --> Port
  A2[billing-none] --> Port
  A3[billing-paddle later] --> Port
```

### Contract

A **contract** is the stable public API for a capability. It is what generated products import. It is not the same thing as a provider adapter. In Node, the `exports` field is specifically intended to define package entry points and clearly define the public interface while encapsulating internals. That makes it a strong fit for factory contract packages. In hexagonal terms, the contract is the port that product code targets. citeturn15view2turn10view0

A short example is `@factory/auth`, which might export `requireUser`, `requireTenantMembership`, `issueSession`, and `verifySession`, while hiding provider-specific code behind the contract package boundary.

```mermaid
flowchart LR
  App[Generated product code] -->|imports public API| Contract[@factory/auth]
  Contract -.stable API.-> Adapters[(auth-jwt-builtin auth-auth0 auth-none)]
```

### Line recipe

A **line recipe** is the declarative assembly sequence for a product family. It tells the kernel which lifecycle services run, in which order, under which gates, with which artifacts. In the uploaded VSM requirements, this is closest to the idea of streams, phases, steps, sprints, and tasks. The important refinement here is that a line recipe is the runtime plan for assembly, not a bag of notes. fileciteturn3file0

A short example is `saas-web-v1`, which might specify `CreateBlueprint → ValidateBlueprint → ComposeComponents → ScaffoldProduct → RunVerificationProfile → PromoteToVerified`.

```mermaid
flowchart LR
  BP[Blueprint] --> F[Foundation]
  F --> A[Auth and tenant]
  A --> R[RBAC]
  R --> V[Verification]
  V --> P[Promotion]
```

### Product blueprint

A **product blueprint** is the normalized, validated build sheet for one product. It captures product identity, product family, capability selections, provider choices, tenancy shape, deployment intent, and references to source inputs such as the product brief and the tech stack file. This is the factory’s canonical “what are we building” document. It should remain declarative, similar in spirit to Backstage templates, which use metadata, inputs, and actions executed by a scaffolding service. fileciteturn3file0 citeturn7view4

A short example is `todo/product.blueprint.json`, which says: multi-tenant web SaaS, workspace-based tenancy, `auth-jwt-builtin`, `rbac-basic`, no billing in wave one, local deploy in development, and SaaS-web verification profile.

```mermaid
flowchart LR
  Brief[Product brief] --> BP[product.blueprint.json]
  Stack[app.stack.json] --> BP
  Defaults[Factory defaults] --> BP
  Policy[Line recipe and governance rules] --> BP
```

### Operator surface

An **operator surface** is a human-facing or agent-facing control surface for running the factory. In your case, the operator surfaces are the CLI, the web control plane, and later MCP/agent access. The uploaded transparency document is very clear that these surfaces must all call the same kernel and write the same operation and telemetry records; they must support dry-run, file change visibility, and actor attribution. fileciteturn3file1

A short example is the CLI command `mfg product scaffold --slug todo`, which writes an operation record, computes planned changes, applies the scaffold if not in dry-run mode, and makes the changed files inspectable from both CLI and web.

```mermaid
flowchart LR
  CLI[CLI] --> K[Factory kernel]
  WEB[Web UI] --> K
  MCP[Agent MCP] --> K
  K --> REG[Operation registry]
  K --> TEL[Telemetry]
```

### Product surface

A **product surface** is an end-user-facing or system-facing surface of the generated software product. This is separate from the operator surface. A product surface can be a web UI, an API, a generated runtime CLI, and later a desktop shell. Keeping operator surfaces and product surfaces distinct is essential, because the factory itself is not the same thing as the software it produces. AWS’s hexagonal guidance is helpful here too: multiple client or interface types can use the same business logic, but they are still separate adapters and surfaces. citeturn10view0

A short example is the generated Todo product exposing a web UI for end users, a REST API for integrations, and later an optional product CLI for admin automation.

```mermaid
flowchart LR
  Factory[Factory kernel] --> WebUI[Product web UI]
  Factory --> API[Product API]
  Factory --> PCLI[Product CLI]
  Users[End users] --> WebUI
  Integrations[Customer systems] --> API
  Ops[Product operators] --> PCLI
```

## Reference architecture and specs decomposition

The reference architecture should be intentionally boring in the middle and intentionally flexible at the edges. The middle is the kernel. The edges are line recipes, provider adapters, operator surfaces, and generated product surfaces. That matches the uploaded kernel-first requirements, Backstage’s scaffolding discipline, and AWS’s ports-and-adapters guidance. It also keeps the added architectural overhead justified, which matters because AWS explicitly notes that adapter-heavy architectures add complexity and maintenance cost when the system does not truly need replaceable inputs and outputs. Your system does need them. fileciteturn3file0 citeturn7view4turn10view0

The lifecycle flow should be:

```mermaid
sequenceDiagram
  actor O as Operator
  participant S as Operator Surface
  participant K as Kernel
  participant R as Registry
  participant C as Component Catalog
  participant P as Product Worktree
  participant V as Verification

  O->>S: run action
  S->>K: invoke kernel service
  K->>R: create operation record
  K->>K: validate inputs
  K->>C: resolve components and recipe
  K->>R: write planned changes
  K->>P: materialize or update product
  K->>V: run verification profile
  V-->>K: pass or fail evidence
  K->>R: finalize operation and run history
  K-->>S: return result
  S-->>O: show plan, status, files, diffs
```

### CreateBlueprint

This service converts raw intent into a normalized build contract. It should be the only service allowed to write `product.blueprint.json`.

| Field | Specification |
|---|---|
| Purpose | Normalize product intent, tech-stack intent, defaults, and governance policies into one blueprint. |
| Inputs | Product brief, `app.stack.json`, optional business-needs file, operator metadata, defaults profile, product family. |
| Outputs | `configs/apps/<slug>/product.blueprint.json`, operation record, source reference metadata. |
| Preconditions | Slug is known or creatable; source files parse; product family exists; vocabulary version is current. |
| Postconditions | A schema-valid blueprint exists with source references, schema version, timestamps, and capability placeholders. |
| Verification checks | JSON schema validation; slug consistency; product type consistency; no missing required capability sections; source references resolvable. |
| Telemetry events | `factory.blueprint.create.start`, `factory.blueprint.create.success`, `factory.blueprint.create.failure`. Core attrs: `factory.product.slug`, `factory.product.type`, `factory.source.count`, `factory.operator.surface`. |
| Failure modes | Slug mismatch, malformed source JSON, unsupported product type, conflicting default policies, missing source file. |

### ValidateBlueprint

This service proves that the blueprint is fit for composition. It should be pure and non-destructive.

| Field | Specification |
|---|---|
| Purpose | Assert that the blueprint is structurally correct, internally coherent, and eligible for line-recipe execution. |
| Inputs | `product.blueprint.json`, schema bundle, vocabulary file, provider registry, line recipe registry. |
| Outputs | Validation report, operation record, optional machine-readable findings JSON. |
| Preconditions | Blueprint exists and is parseable; schemas are available. |
| Postconditions | A pass/fail verdict exists with errors, warnings, and remediation hints. |
| Verification checks | Schema validity; provider names resolvable; capability dependencies satisfied; product type maps to a recipe; governance-required fields present. |
| Telemetry events | `factory.blueprint.validate.start`, `.success`, `.failure`. Attrs: `factory.error.count`, `factory.warning.count`, `factory.validation.strict`. |
| Failure modes | Unknown provider, deleted recipe reference, missing required env declarations, unsupported deployment/provider combination. |

### ComposeComponents

This service resolves the blueprint into a deterministic component plan. This is the service where ambiguity must fail loudly; silent partial composition is unacceptable. That approach is consistent with the uploaded requirements’ insistence on deterministic plans and traceability. fileciteturn3file0

| Field | Specification |
|---|---|
| Purpose | Select exactly one provider adapter per required capability, expand dependencies, and generate a deterministic component plan. |
| Inputs | Validated blueprint, line recipe, component manifests, contract registry, provider-compatibility rules. |
| Outputs | `runs/<runId>/component-plan.json`, dry-run plan, planned file/dependency/env changes, operation record. |
| Preconditions | Blueprint validation passed; recipe exists; required capabilities have at least one eligible provider or an explicit sentinel. |
| Postconditions | Composition plan is sorted, deterministic, provenance-tagged, and replayable. |
| Verification checks | One adapter per capability; dependency closure complete; no conflicting materializers; all required env vars declared; no cyclic component dependency graph. |
| Telemetry events | `factory.compose.start`, `.success`, `.failure`; also span attrs `factory.capability`, `factory.component.id`, `factory.component.version`, `factory.recipe.id`. |
| Failure modes | Ambiguous adapter match, no provider match, cyclic dependency graph, conflicting target paths, manifest schema failure. |

### ScaffoldProduct

This service materializes the component plan into a generated product. It is the first lifecycle step that may change the filesystem, so it must always create snapshots and support dry-run. That requirement comes straight from the uploaded transparency and reliability requirements. fileciteturn3file0 fileciteturn3file1

| Field | Specification |
|---|---|
| Purpose | Write or update product code, configs, docs, and environment templates from the component plan. |
| Inputs | Component plan, artifact catalog, target worktree path, existing product state, scaffold strategies, dry-run flag. |
| Outputs | Product files, `scaffold-report.json`, snapshot, applied-changes manifest, operation record. |
| Preconditions | Component plan exists; target worktree is writable; snapshot storage available. |
| Postconditions | Either all materializations succeed and are recorded, or the filesystem is restored to the prior snapshot. |
| Verification checks | Planned vs applied change parity; no orphan partial writes; dependency files remain valid JSON; `.env.example` updated idempotently; target files honor merge strategy. |
| Telemetry events | `factory.scaffold.start`, `.success`, `.failure`; attrs `factory.file.create.count`, `factory.file.modify.count`, `factory.file.delete.count`, `factory.snapshot.id`. |
| Failure modes | Write conflict, invalid target `package.json`, template source missing, permission denied, snapshot creation failure, path collision. |

### RunVerificationProfile

This service validates the generated product against the product-family hardness profile. It should combine automated checks and human-gated reviews. NIST SSDF recommends integrating secure development practices into each SDLC implementation, while OWASP ASVS provides a basis for testing technical security controls and is available in machine-readable formats suitable for automation. OpenTelemetry then gives the telemetry vocabulary for the evidence trail. citeturn16view0turn16view1turn7view2turn7view3

| Field | Specification |
|---|---|
| Purpose | Prove that the assembled product satisfies the required checks for security, tenancy, reliability, observability, deployment readiness, and product-family rules. |
| Inputs | Product worktree, verification profile, hardness profile, standards map, optional human-review queue. |
| Outputs | `verification-report.json`, test outputs, gate decisions, traceability records, operation record. |
| Preconditions | Product worktree exists; verification profile exists; required secrets or mocks available for non-production tests. |
| Postconditions | A complete verification verdict with per-check status exists; failed checks block promotion unless explicitly waivered. |
| Verification checks | Unit/integration tests; lint/type/build; threat-model or checklist gates; ASVS/SSDF traceability references; deploy smoke checks as applicable. |
| Telemetry events | `factory.verify.start`, `.check`, `.success`, `.failure`; attrs `factory.check.id`, `factory.check.kind`, `factory.standard.ref`, `factory.failed.count`. |
| Failure modes | Test failure, missing secret or fixture, human gate rejection, flaky external dependency, unverifiable standards mapping. |

### PromoteToVerified

This service makes a run eligible as a reusable, trusted output. It should also be the step that updates any verified-product registries.

| Field | Specification |
|---|---|
| Purpose | Promote a passing run to verified status and publish its evidence and version tuple to the registry. |
| Inputs | Run ID, verification report, snapshots, signer/approver identity, promotion policy. |
| Outputs | Updated `verified-products.json`, promotion record, immutable run summary. |
| Preconditions | Verification passed or permitted waivers exist; snapshot is restorable; required approver role present. |
| Postconditions | Registry reflects the newly verified state; promotion is auditable and reversible. |
| Verification checks | Evidence complete; approval role valid; no unresolved critical errors; version policy satisfied; rollback target exists. |
| Telemetry events | `factory.promote.start`, `.success`, `.failure`; attrs `factory.run.id`, `factory.approver.id`, `factory.waiver.count`. |
| Failure modes | Missing report, failed gate, unauthorized approver, duplicate promotion, snapshot absent. |

### InspectRunHistory

This service is the operator’s audit view. The uploaded transparency doc makes its shape clear: actor, command, args, dry-run, planned changes, result, and file visibility. fileciteturn3file1

| Field | Specification |
|---|---|
| Purpose | Retrieve and render the historical trail of all actions affecting a product or run. |
| Inputs | Product slug and/or run ID, filters, pagination, actor filter, result filter. |
| Outputs | Ordered operation records, file-change summaries, links to snapshots, logs, and diffs. |
| Preconditions | Registry available; product exists. |
| Postconditions | Operator can see what was planned, what ran, who ran it, and what changed. |
| Verification checks | Operation IDs resolve; history ordering stable; related files and snapshots exist or are clearly marked missing. |
| Telemetry events | `factory.history.read`; attrs `factory.product.slug`, `factory.filter.actor`, `factory.filter.limit`. |
| Failure modes | Corrupt operation record, missing snapshot reference, pagination cursor invalid, registry unavailable. |

### Rollback

This service is the compensating action for bad scaffolds, bad upgrades, or bad promotions. It must never silently edit forward into a failure; it must consciously restore to a known-good state. That requirement follows directly from the uploaded reliability and reversibility requirements. fileciteturn3file0

| Field | Specification |
|---|---|
| Purpose | Restore product state and registry state to a prior approved snapshot or run boundary. |
| Inputs | Product slug, target run ID or snapshot ID, operator reason, rollback policy. |
| Outputs | Restored worktree, `rollback-report.json`, compensation operation record, updated registry history. |
| Preconditions | Restorable snapshot exists; approver role or elevated operator role present. |
| Postconditions | Product worktree and registry reflect the selected prior state; rollback itself is fully auditable. |
| Verification checks | Snapshot checksum valid; target run was previously successful; restored worktree passes minimum integrity checks; no partial restore remains. |
| Telemetry events | `factory.rollback.start`, `.success`, `.failure`; attrs `factory.rollback.target`, `factory.rollback.reason`, `factory.snapshot.id`. |
| Failure modes | Snapshot missing, checksum mismatch, permission denied, restore conflict, registry replay failure. |

## Component taxonomy and component-lifecycle decomposition

The uploaded requirements are already explicit that each promoted component must carry a contract package, manifest, provider implementation, materializers, verification profile, telemetry conventions, and upgrade policy. The table below turns that requirement into an initial working taxonomy for the first product line. It also intentionally prioritizes tenancy, auth, and authorization first, because SaaS identity and tenant-scoped access are foundational in AWS and Azure guidance, while billing requires asynchronous, retry-safe webhook processing and should not be your first proving element. fileciteturn3file0 citeturn7view0turn5view0turn5view1turn6view1turn14view0

| Component name | Contract package API summary | Manifest schema snippet | Provider adapters | Materializers | Verification profile | Telemetry keys |
|---|---|---|---|---|---|---|
| tenant-context | `resolveTenant()`, `requireTenant()`, `switchTenant()` | `{capability:"tenant-context", blueprintKey:"tenantDetail", appliesWhen:{requirements:{needsTenantContext:true}}}` | `tenant-workspace-core`, `tenant-none` | request middleware, tenant claim parser, tenancy docs, `.env.example` | tenant claim present, tenant switch rules, cross-tenant denial tests | `tenant.id`, `tenant.model`, `tenant.isolation`, `factory.component.id` |
| auth | `issueSession()`, `verifySession()`, `requireUser()` | `{capability:"auth", blueprintKey:"authDetail"}` | `auth-none`, `auth-jwt-builtin`, `auth-auth0`, `auth-clerk` | API auth routes, middleware, login UI partials, secrets template | session issuance, verification, expiry, revocation, auth failure tests | `auth.provider`, `auth.session_model`, `user.id.hash`, `http.route` |
| membership-rbac | `listMemberships()`, `requireRole()`, `grantRole()` | `{capability:"rbac", blueprintKey:"rbacDetail"}` | `rbac-basic`, `rbac-policy-engine`, `rbac-none` | policy files, guards, admin pages, seed data | tenant-scoped role checks, privilege escalation tests, admin audit | `rbac.provider`, `rbac.role`, `rbac.decision`, `tenant.id` |
| audit-log | `recordAuditEvent()`, `queryAuditEvents()` | `{capability:"audit", blueprintKey:"auditDetail"}` | `audit-jsonl`, `audit-db`, `audit-none` | event emitters, persistence adapter, admin viewer | completeness, tamper-evidence checks, retention checks | `audit.event.type`, `audit.actor.type`, `audit.result` |
| entitlements | `isFeatureEnabled()`, `getPlan()`, `evaluateEntitlement()` | `{capability:"entitlements", blueprintKey:"entitlementDetail"}` | `entitlements-static`, `entitlements-openfeature`, `entitlements-none` | feature-gate bindings, plan tables, policy docs | plan gating tests, upgrade/downgrade behavior, default-safe behavior | `feature_flag.key`, `feature_flag.provider`, `plan.id` |
| billing | `createCustomer()`, `createSubscription()`, `handleWebhook()` | `{capability:"billing", blueprintKey:"billingDetail"}` | `billing-none`, `billing-stripe` | webhook route, billing service, portal links, env wiring | signature verification, duplicate handling, async retries, state transitions | `billing.provider`, `billing.event.type`, `billing.subscription.status`, `event.id` |
| email-notifications | `sendEmail()`, `sendInvite()`, `sendReceipt()` | `{capability:"email", blueprintKey:"emailDetail"}` | `email-console-dev`, `email-postmark`, `email-sendgrid` | notification templates, background worker hooks, env docs | template render tests, delivery failure handling, bounce policy checks | `email.provider`, `email.template.id`, `email.delivery.status` |
| jobs | `enqueueJob()`, `handleJob()`, `retryJob()` | `{capability:"jobs", blueprintKey:"jobsDetail"}` | `jobs-inmemory-dev`, `jobs-bullmq-redis` | queue bootstrap, worker module, retry policy config | retry policy, poison-message handling, job idempotency | `job.queue.name`, `job.id`, `job.retry.count`, `job.result` |
| storage | `putObject()`, `getObject()`, `deleteObject()` | `{capability:"storage", blueprintKey:"storageDetail"}` | `storage-local-fs`, `storage-s3`, `storage-azure-blob` | upload routes, object client wrapper, policy docs | upload constraints, signed URL policy, delete semantics | `storage.provider`, `storage.bucket`, `storage.object.key` |
| deploy | `deploy()`, `promoteDeploy()`, `rollbackDeploy()` | `{capability:"deploy", blueprintKey:"deployDetail"}` | `deploy-local-dev`, `deploy-docker-local`, `deploy-vercel`, `deploy-railway`, `deploy-unraid` | deploy scripts, manifests, CI workflow fragments | preview smoke, release traceability, rollback evidence | `deploy.provider`, `deploy.environment`, `deploy.release.id` |

A promoted component should move through this lifecycle:

```mermaid
flowchart LR
  C[Define contract] --> M[Declare manifest]
  M --> A[Implement provider adapter]
  A --> T[Create materializers]
  T --> V[Bind verification profile]
  V --> O[Bind telemetry]
  O --> P[Promote component]
  P --> U[Upgrade installed products safely]
```

### Define contract package

This is where capability stability begins. The contract package is the public API and should use Node `exports` to make that API explicit. SemVer then becomes meaningful because versioning only works when the public API is clear and released versions are immutable. citeturn15view2turn15view1turn12view0

| Field | Specification |
|---|---|
| Purpose | Define the stable public API for a capability independent of any provider. |
| Inputs | Capability name, product needs, domain invariants, public types. |
| Outputs | `packages/contracts/<capability>/package.json`, `src/index.ts`, docs, changelog. |
| Preconditions | Capability boundary is agreed; vocabulary entry exists. |
| Postconditions | Consumer code can depend on the contract without importing provider internals. |
| Verification checks | `exports` defined; no deep imports required; public types compile; API docs exist. |
| Telemetry events | `factory.component.contract.define` |
| Failure modes | Contract leaks provider details, unstable API, missing version policy, cyclic dependency on adapter. |

### Declare manifest

The manifest is the factory-facing declaration that tells the composer when and how the component applies. It is the contract between the adapter and the factory.

| Field | Specification |
|---|---|
| Purpose | Declare applicability, dependencies, env requirements, files, and upgrade semantics. |
| Inputs | Contract package, target capability, blueprint keys, provider-specific conditions. |
| Outputs | `manifest.json` or `manifest.yaml` for the provider adapter. |
| Preconditions | Contract exists; blueprint schema exposes the needed selector fields. |
| Postconditions | Composer can evaluate provider selection without importing runtime code. |
| Verification checks | Manifest schema valid; applicability clauses mutually exclusive where required; required env keys documented. |
| Telemetry events | `factory.component.manifest.validate` |
| Failure modes | Invalid schema, ambiguous applicability, missing blueprint key, undocumented env requirement. |

### Implement provider adapter

This is the concrete runtime implementation. It should depend on the contract package, never the other way around.

| Field | Specification |
|---|---|
| Purpose | Implement the provider-specific runtime behavior for the capability. |
| Inputs | Contract package, provider SDK or local implementation, provider config. |
| Outputs | Adapter source code, provider package metadata, integration docs. |
| Preconditions | Contract and manifest exist. |
| Postconditions | Provider behavior is callable through the contract surface. |
| Verification checks | Contract compliance tests, provider SDK initialization tests, provider isolation tests. |
| Telemetry events | `factory.component.adapter.build`, `factory.component.adapter.test` |
| Failure modes | Provider-only types leak into contract, secret handling unsafe, provider SDK misconfigured. |

### Create materializers

Materializers are what make the provider real inside a generated product. The uploaded docs call these templates/generators and treat them as first-class artifacts. fileciteturn3file0

| Field | Specification |
|---|---|
| Purpose | Write product-local files and config changes that activate the adapter in a generated product. |
| Inputs | Adapter code, target worktree conventions, merge strategy, env docs. |
| Outputs | Template files, code mods, `.env.example` fragments, README fragments. |
| Preconditions | Adapter exists; target paths and strategies defined. |
| Postconditions | Scaffold can materialize provider-specific glue code with idempotent behavior. |
| Verification checks | Dry-run output valid; re-run idempotency; merge conflicts detectable; generated code builds. |
| Telemetry events | `factory.component.materializer.plan`, `.apply` |
| Failure modes | Path collision, invalid generated syntax, destructive overwrite without strategy, drift between adapter and templates. |

### Bind verification profile

This is where you define what “good enough to trust” means for the component. NIST SSDF and OWASP ASVS are the correct normative anchors here. OWASP specifically makes ASVS requirement lists available in JSON and CSV, which is valuable for machine-linked hardness/traceability files. citeturn16view0turn16view1

| Field | Specification |
|---|---|
| Purpose | Attach concrete automated and human-gated checks to the component. |
| Inputs | Component behavior, standards map, product-family hardness profile. |
| Outputs | Verification profile entries, traceability mapping, test templates. |
| Preconditions | Component behavior is implemented. |
| Postconditions | The component can be evaluated consistently during scaffold, upgrade, and promotion. |
| Verification checks | Automated tests present; standards refs recorded; threat and abuse cases considered; false-positive policy defined. |
| Telemetry events | `factory.component.verify.profile.bind` |
| Failure modes | No standards traceability, tests too narrow, human review undefined, profile drift from runtime behavior. |

### Bind telemetry contract

Telemetry must be designed, not improvised. OpenTelemetry semantic conventions exist specifically to standardize attribute names and behaviors across traces, metrics, logs, exceptions, HTTP, feature flags, CICD systems, and CLI programs. citeturn7view2turn7view3turn9view0turn9view1turn9view2turn9view3

| Field | Specification |
|---|---|
| Purpose | Define the observable events, metrics, logs, and attributes the component must emit. |
| Inputs | Component runtime actions, OTel mapping policy, privacy rules. |
| Outputs | Telemetry spec, instrumentation helpers, dashboards or reference queries. |
| Preconditions | Key runtime paths identified. |
| Postconditions | Operators can observe component selection, runtime behavior, and failures consistently. |
| Verification checks | Required events emitted; no secret leakage; attribute cardinality controlled; HTTP/CLI/error paths instrumented. |
| Telemetry events | `factory.component.telemetry.bind` and runtime domain events. |
| Failure modes | Secret leakage, inconsistent naming, missing error spans, unbounded label cardinality. |

### Promote component

Promotion means the component is trustworthy enough for product use.

| Field | Specification |
|---|---|
| Purpose | Move a component from draft to catalog-approved status. |
| Inputs | Contract, manifest, adapter, materializers, verification profile, telemetry contract, docs. |
| Outputs | Catalog registry entry, approved version tag, release note. |
| Preconditions | Required artifacts complete; tests passed. |
| Postconditions | Component becomes eligible for composition in production line recipes. |
| Verification checks | Artifact completeness; version assigned; changelog written; upgrade notes exist. |
| Telemetry events | `factory.component.promote.start`, `.success`, `.failure` |
| Failure modes | Missing upgrade docs, incompatible contract diff, unpublished verification evidence, unresolved critical defects. |

### Upgrade installed products

A component is not done when it first works. It is done when products can upgrade safely. This is where SemVer, Node `exports`, and snapshot-backed rollback become operational, not theoretical. citeturn12view0turn15view2

| Field | Specification |
|---|---|
| Purpose | Safely move products from one component version or provider to another. |
| Inputs | Current product manifest, target component version/provider, migration policy, run snapshot. |
| Outputs | Upgrade plan, dry-run diff, migrated files, verification report, optional rollback target. |
| Preconditions | Current product state known; source and target components are catalog-approved; snapshot exists. |
| Postconditions | Product is upgraded, verified, and promotable, or reverted safely. |
| Verification checks | Contract compatibility; migration steps present; data or config transforms valid; dual-run window defined where necessary. |
| Telemetry events | `factory.component.upgrade.plan`, `.apply`, `.rollback` |
| Failure modes | Breaking contract change without migration, incompatible config, data migration gap, verification regression. |

## CLI-first runbook and web control plane

The uploaded transparency document makes the CLI/web operational model very clear: impactful actions must create operation records, support dry-run, show what would happen, record what actually happened, and make file changes reviewable. The runbook below turns that into a concrete command system. fileciteturn3file1

The command tree below is intentionally normalized around kernel services. If you want backward-compatible aliases for older commands, add them later, but the lifecycle should be named after what the kernel actually does.

### Exit codes

| Exit code | Meaning |
|---|---|
| `0` | Success |
| `2` | Input or schema validation error |
| `3` | Composition ambiguity or missing provider |
| `4` | Preconditions unmet or authorization failure |
| `5` | Scaffold write conflict or filesystem failure |
| `6` | Verification failed |
| `7` | Promotion denied by gate |
| `8` | Rollback failed |
| `9` | Upgrade rule violation |
| `130` | Interrupted by operator |

### Sample input files

The examples below use JSON because your current direction is Node/npm and the uploaded requirements already use JSON heavily. Backstage uses YAML for templates, but the underlying principle is the same: keep inputs declarative and action-oriented. citeturn7view4

`configs/apps/todo/product.blueprint.json`

```json
{
  "schemaVersion": 1,
  "slug": "todo",
  "productType": "saas-web",
  "displayName": "Todo SaaS",
  "sourceRefs": {
    "brief": "configs/apps/todo/todo.json",
    "stack": "configs/apps/todo/app.stack.json"
  },
  "tenantDetail": {
    "provider": "tenant-workspace-core",
    "tenantModel": "workspace",
    "isolation": "row-level",
    "requirements": {
      "needsTenantContext": true
    }
  },
  "authDetail": {
    "provider": "auth-jwt-builtin",
    "sessionModel": "stateless-jwt",
    "requirements": {
      "needsAuth": true
    }
  },
  "rbacDetail": {
    "provider": "rbac-basic",
    "roles": ["owner", "admin", "member", "guest"],
    "requirements": {
      "needsRbac": true
    }
  },
  "billingDetail": {
    "provider": "billing-none",
    "requirements": {
      "needsBilling": false
    }
  },
  "deployDetail": {
    "provider": "deploy-local-dev",
    "environment": "dev"
  }
}
```

`configs/apps/todo/app.stack.json`

```json
{
  "schemaVersion": 3,
  "appSlug": "todo",
  "productType": "saas-web",
  "frontend": { "stack": "nextjs-react-ts" },
  "backend": { "runtime": "nodejs-fastify" },
  "database": "postgres",
  "cache": "redis",
  "tooling": {
    "packageManager": "npm",
    "monorepo": "npm-workspaces",
    "apiStyle": "rest-json",
    "testing": "vitest"
  },
  "observability": "otel"
}
```

`configs/apps/todo/line.recipe.json`

```json
{
  "schemaVersion": 1,
  "recipeId": "saas-web-v1",
  "productType": "saas-web",
  "services": [
    "CreateBlueprint",
    "ValidateBlueprint",
    "ComposeComponents",
    "ScaffoldProduct",
    "RunVerificationProfile",
    "PromoteToVerified"
  ],
  "promotionGates": [
    "schema-valid",
    "plan-deterministic",
    "snapshot-created",
    "verification-green"
  ],
  "rollbackPolicy": {
    "snapshotBeforeScaffold": true,
    "snapshotBeforeUpgrade": true
  }
}
```

### Lifecycle commands and sample sessions

#### CreateBlueprint

**Exact syntax**

```bash
npm run mfg -- blueprint create \
  --slug todo \
  --product-type saas-web \
  --brief configs/apps/todo/todo.json \
  --stack configs/apps/todo/app.stack.json \
  --out configs/apps/todo/product.blueprint.json
```

**Expected stdout**

```console
[blueprint] loading brief: configs/apps/todo/todo.json
[blueprint] loading stack: configs/apps/todo/app.stack.json
[blueprint] normalized capabilities: tenant-context, auth, rbac, billing, deploy
[blueprint] wrote: configs/apps/todo/product.blueprint.json
[blueprint] op=OP-00001 run=RUN-2026-05-20-0001 status=success
```

**Expected stderr on failure**

```console
[blueprint] error: slug mismatch
[blueprint] brief.vertical=todo-app, --slug=todo
hint: align the brief slug or rerun with the correct --slug
```

**Artifacts**

`configs/apps/todo/product.blueprint.json`, `state/registry/operations/OP-00001.json`

#### ValidateBlueprint

**Exact syntax**

```bash
npm run mfg -- blueprint validate \
  --slug todo \
  --blueprint configs/apps/todo/product.blueprint.json \
  --strict
```

**Expected stdout**

```console
[validate] blueprint: configs/apps/todo/product.blueprint.json
[validate] schema: pass
[validate] provider references: pass
[validate] recipe compatibility: pass
[validate] result: PASS
[validate] op=OP-00002 run=RUN-2026-05-20-0001 status=success
```

**Expected stderr on failure**

```console
[validate] result: FAIL
  - unknown provider "rbac-pro"
  - missing tenantDetail.requirements.needsTenantContext
```

**Artifacts**

`runs/RUN-2026-05-20-0001/validation-report.json`

#### ComposeComponents

**Exact syntax**

```bash
npm run mfg -- components compose \
  --slug todo \
  --blueprint configs/apps/todo/product.blueprint.json \
  --line configs/apps/todo/line.recipe.json \
  --out runs/RUN-2026-05-20-0001/component-plan.json \
  --dry-run
```

**Expected stdout**

```console
PLAN (compose todo)
Selections:
  tenant-context -> tenant-workspace-core@1.0.0
  auth           -> auth-jwt-builtin@1.2.0
  rbac           -> rbac-basic@1.0.0
  billing        -> billing-none@1.0.0

Planned files:
  + api/src/middleware/tenant-context.ts
  + api/src/middleware/require-auth.ts
  + api/src/authorization/rbac.ts

Planned deps:
  + @factory/auth
  + jose

Planned env:
  + JWT_SECRET
  + JWT_ISSUER

No changes were applied because --dry-run was set.
```

**Expected stderr on failure**

```console
[compose] error: capability "auth" matched 2 adapters
  - auth-jwt-builtin
  - auth-auth0
hint: tighten blueprint.authDetail.provider or fix appliesWhen clauses
```

**Artifacts**

`runs/RUN-2026-05-20-0001/component-plan.json`, operation record with `planned_changes`

#### ScaffoldProduct

**Exact syntax**

```bash
npm run mfg -- product scaffold \
  --slug todo \
  --plan runs/RUN-2026-05-20-0001/component-plan.json \
  --output products/todo \
  --snapshot
```

**Expected stdout**

```console
[scaffold] snapshot created: SNAP-2026-05-20-0001
[scaffold] wrote 7 files
[scaffold] modified 2 files
[scaffold] added 2 dependencies
[scaffold] added 2 env keys
[scaffold] artifact: products/todo
[scaffold] op=OP-00003 run=RUN-2026-05-20-0001 status=success
```

**Expected stderr on failure**

```console
[scaffold] error: target package.json is invalid JSON
[scaffold] snapshot restore: success
[scaffold] no partial writes remain
```

**Artifacts**

`products/todo/**`, `runs/RUN-2026-05-20-0001/scaffold-report.json`, `runs/RUN-2026-05-20-0001/snapshot/**`

#### RunVerificationProfile

**Exact syntax**

```bash
npm run mfg -- verification run \
  --slug todo \
  --profile definitions/hardness/saas-web.hardness.json \
  --report runs/RUN-2026-05-20-0001/verification-report.json
```

**Expected stdout**

```console
[verify] build: pass
[verify] lint: pass
[verify] auth session checks: pass
[verify] tenant isolation checks: pass
[verify] observability checks: pass
[verify] result: PASS (23/23 checks green)
[verify] op=OP-00004 run=RUN-2026-05-20-0001 status=success
```

**Expected stderr on failure**

```console
[verify] result: FAIL
  - SEC-AUTH-SESSION: refresh token route missing
  - TENANT-ISOLATION: cross-tenant read allowed for role=guest
exit=6
```

**Artifacts**

`runs/RUN-2026-05-20-0001/verification-report.json`, test logs, traceability records

#### PromoteToVerified

**Exact syntax**

```bash
npm run mfg -- promotion approve \
  --slug todo \
  --run RUN-2026-05-20-0001 \
  --approver you@example.com
```

**Expected stdout**

```console
[promote] checks: schema-valid, plan-deterministic, snapshot-created, verification-green
[promote] registry updated: state/registry/verified-products.json
[promote] todo@RUN-2026-05-20-0001 promoted to verified
[promote] op=OP-00005 run=RUN-2026-05-20-0001 status=success
```

**Expected stderr on failure**

```console
[promote] denied: verification status is FAIL
[promote] missing required gate: verification-green
```

**Artifacts**

`state/registry/verified-products.json`, promotion record

#### InspectRunHistory

**Exact syntax**

```bash
npm run mfg -- history show \
  --slug todo \
  --limit 10
```

**Expected stdout**

```console
OP-00001  cli:you      blueprint create         success
OP-00002  cli:you      blueprint validate       success
OP-00003  cli:you      product scaffold         success
OP-00004  agent:cursor verification run --dry  success
OP-00005  web:you      promotion approve        success
```

**Artifacts**

Read-only registry response; optional `--json` output for automation

#### Rollback

**Exact syntax**

```bash
npm run mfg -- rollback apply \
  --slug todo \
  --to-run RUN-2026-05-20-0001 \
  --reason "auth migration regression"
```

**Expected stdout**

```console
[rollback] target snapshot: SNAP-2026-05-20-0001
[rollback] restoring products/todo
[rollback] registry compensation entry created
[rollback] result: SUCCESS
[rollback] op=OP-00006 run=RUN-2026-05-20-0002 status=success
```

**Expected stderr on failure**

```console
[rollback] error: snapshot not found for target run
[rollback] no destructive action was taken
```

**Artifacts**

`runs/RUN-2026-05-20-0002/rollback-report.json`, compensation operation record

### Matching web control-plane mapping

The web surface must remain a thin adapter over the same kernel. The uploaded transparency requirement is especially important here: the web UI is not allowed to invent separate execution paths or hidden agent behaviors. It should call the same kernel services and then render the same operation records, plans, diffs, and histories the CLI writes. fileciteturn3file1

| Method and path | Kernel service | Auth requirement | Request body | Response body |
|---|---|---|---|---|
| `POST /api/v1/blueprints` | CreateBlueprint | `factory.operator:write` | `CreateBlueprintRequest` | `OperationResponse<CreateBlueprintResult>` |
| `POST /api/v1/blueprints/{slug}:validate` | ValidateBlueprint | `factory.operator:read` | `ValidateBlueprintRequest` | `OperationResponse<ValidationReport>` |
| `POST /api/v1/component-plans` | ComposeComponents | `factory.operator:write` | `ComposeComponentsRequest` | `OperationResponse<ComponentPlan>` |
| `POST /api/v1/scaffolds` | ScaffoldProduct | `factory.operator:write` | `ScaffoldProductRequest` | `OperationResponse<ScaffoldReport>` |
| `POST /api/v1/verifications` | RunVerificationProfile | `factory.reviewer:write` | `VerificationRunRequest` | `OperationResponse<VerificationReport>` |
| `POST /api/v1/promotions` | PromoteToVerified | `factory.approver:write` | `PromotionRequest` | `OperationResponse<PromotionResult>` |
| `GET /api/v1/history?slug=todo` | InspectRunHistory | `factory.operator:read` | query params | `HistoryResponse` |
| `POST /api/v1/rollbacks` | Rollback | `factory.approver:write` | `RollbackRequest` | `OperationResponse<RollbackReport>` |
| `GET /api/v1/files/{slug}` | File show | `factory.operator:read` | query `path=` | file content payload |
| `GET /api/v1/diffs/{slug}` | File diff | `factory.operator:read` | query `path=` | unified diff payload |

A minimal request/response schema set should look like this:

```json
{
  "CreateBlueprintRequest": {
    "slug": "todo",
    "productType": "saas-web",
    "briefRef": "configs/apps/todo/todo.json",
    "stackRef": "configs/apps/todo/app.stack.json",
    "outRef": "configs/apps/todo/product.blueprint.json"
  },
  "ComposeComponentsRequest": {
    "slug": "todo",
    "blueprintRef": "configs/apps/todo/product.blueprint.json",
    "lineRecipeRef": "configs/apps/todo/line.recipe.json",
    "dryRun": true
  },
  "OperationResponse": {
    "opId": "OP-00003",
    "runId": "RUN-2026-05-20-0001",
    "status": "success",
    "plannedChanges": {
      "create": ["api/src/middleware/require-auth.ts"],
      "modify": ["api/package.json", "api/.env.example"],
      "delete": []
    },
    "appliedChanges": {
      "create": ["api/src/middleware/require-auth.ts"],
      "modify": ["api/package.json", "api/.env.example"],
      "delete": []
    },
    "artifacts": [
      "runs/RUN-2026-05-20-0001/component-plan.json"
    ]
  }
}
```

For operator identity, use a managed IdP and role-based operator permissions. Azure’s multitenant identity guidance recommends against building your own IdP and explicitly allows storing authorization data in the application tier when that is the right fit. AWS’s SaaS guidance reinforces that tenant or context binding should be first-class. Applied to the factory, that means CLI and web operators authenticate with a managed identity system, while operator roles such as `factory.operator`, `factory.reviewer`, and `factory.approver` can live in the factory’s authorization layer. citeturn5view0turn5view1turn7view0

### Failure handling and recovery commands

The recovery runbook should be as concrete as the happy path.

| Scenario | Command | Expected outcome |
|---|---|---|
| Inspect last operation | `npm run mfg -- history show --slug todo --limit 1 --json` | Returns latest op with actor, args, dry-run, status, artifact refs |
| Show scaffolded file | `npm run mfg -- file show --slug todo --path api/src/middleware/require-auth.ts` | Prints current generated file |
| Diff file vs generated baseline | `npm run mfg -- file diff --slug todo --path api/src/middleware/require-auth.ts` | Unified diff against last generated version |
| Re-run composition after fixing blueprint | `npm run mfg -- components compose --slug todo --blueprint configs/apps/todo/product.blueprint.json --line configs/apps/todo/line.recipe.json --replace` | Overwrites plan with new deterministic plan |
| Re-run scaffold from latest plan | `npm run mfg -- product scaffold --slug todo --plan runs/<runId>/component-plan.json --snapshot` | Applies latest materialization with new snapshot |
| Revert a promotion | `npm run mfg -- promotion revoke --slug todo --run RUN-2026-05-20-0001 --reason "promotion invalidated"` | Marks promotion revoked, keeps audit trail |
| Roll back worktree | `npm run mfg -- rollback apply --slug todo --to-run RUN-2026-05-20-0001 --reason "regression"` | Restores prior snapshot |
| Safe upgrade plan | `npm run mfg -- upgrade plan --slug todo --component auth --to auth-auth0@2.0.0` | Creates upgrade plan without modifying worktree |
| Safe upgrade apply | `npm run mfg -- upgrade apply --slug todo --plan runs/<runId>/upgrade-plan.json --dry-run` | Shows changes before actual upgrade |
| Inspect logs | `npm run mfg -- logs show --run RUN-2026-05-20-0001 --stream stderr` | Prints captured logs for the run |

## Governance, roadmap, and worked examples

The governance model has to do two jobs at once: keep the factory safe enough to trust, and keep it small enough to move. NIST SSDF is the right source for integrating secure practices into the SDLC. OWASP ASVS is the right source for technical verification requirements. OpenTelemetry is the right source for telemetry vocabulary. Backstage is the right precedent for declarative scaffolding. npm workspaces and Node `exports` are the right package-boundary tools. SemVer is the right versioning policy. AWS and Azure are the right architecture references for SaaS identity and authorization. Stripe is the right operational authority for billing behaviors. citeturn16view0turn16view1turn7view3turn7view4turn7view5turn15view2turn12view0turn7view0turn5view0turn5view1turn6view0turn6view1turn14view0turn14view1

### Governance rules

A component or product promotion should clear these gates before it becomes reusable or verified:

| Gate | Rule | Evidence |
|---|---|---|
| Schema gate | All input, manifest, recipe, and report files validate against current schemas | Validation report |
| Determinism gate | Composition produces one stable provider selection per capability | Component plan |
| Snapshot gate | A restorable snapshot exists before scaffold, upgrade, or rollback-sensitive changes | Snapshot manifest |
| Security gate | Required SSDF and ASVS-backed checks pass or are formally waived | Verification report with standards refs |
| Telemetry gate | Required telemetry events and attributes are emitted without secret leakage | Telemetry report |
| Audit gate | Operation record exists with actor, command, args, dry-run, planned/applied changes, and result | Operation record |
| Upgrade gate | Public API versioning and migration rules are satisfied | Changelog, upgrade plan |
| Rollback gate | Prior verified state can be restored | Rollback test or snapshot validation |

The versioning policy should be:

| Artifact type | Versioning rule |
|---|---|
| Contract packages | SemVer, with `major` for public API breaks, `minor` for backward-compatible additions, `patch` for fixes |
| Provider adapters | SemVer, but must also declare compatible contract version ranges |
| Line recipes | SemVer, but recipe upgrades apply to new runs by default unless explicitly opted into for existing products |
| Verification profiles | SemVer or dated profile IDs; changes that tighten gates must be visible and reviewable |
| Blueprints | Monotonic revision field plus run-level provenance; not treated as reusable packages |

That policy is justified because SemVer explicitly requires a declared public API, immutable released versions, and major/minor/patch increments tied to compatibility, while Node `exports` gives you the technical mechanism to define and protect the public contract surface. citeturn12view0turn15view2turn15view1

For security, use SSDF to define process expectations and ASVS to define technical verification requirements. Use versioned ASVS references in traceability records so the verification target does not drift ambiguously with future ASVS revisions; OWASP explicitly recommends including the ASVS version identifier when referencing requirements. citeturn16view0turn16view1

For billing-specific governance, require all of the following in any promoted Stripe billing component: HTTPS webhook endpoint in non-local environments, signature verification, asynchronous processing, duplicate-event protection, tolerance for retries, tolerance for out-of-order events, and idempotency keys on outbound POST operations. Stripe’s official docs directly call out all of those behaviors. citeturn6view0turn6view1turn6view2turn14view0turn14view1

### Prioritized implementation roadmap

The right roadmap is short, layered, and ruthless about scope.

| Wave | Duration | Milestones | Acceptance criteria | Success metrics |
|---|---|---|---|---|
| Vocabulary and schemas | 1 week | Freeze glossary, schema bundle, operation record shape, line-recipe schema | All core files schema-validated; vocabulary file adopted across docs | Zero conflicting term definitions in code/docs |
| Kernel normalization | 2 weeks | Implement CreateBlueprint, ValidateBlueprint, ComposeComponents, operation recorder | CLI can create, validate, and plan without touching product files | Compose dry-run under 5 seconds on reference app |
| Tenancy, auth, and RBAC baseline | 3 weeks | Implement tenant-context, auth-jwt-builtin, rbac-basic, audit-log for reference app | Todo reference app runs locally with tenant-scoped auth and role checks | Cross-tenant denial tests all pass; no ambiguous component matches |
| Scaffold, verification, and rollback | 2 weeks | Snapshot-backed scaffold, verification profile runner, rollback service | Scaffold is idempotent; failed scaffold restores cleanly; verification report generated | Successful rollback drill in under 2 minutes |
| Web control plane | 2 weeks | HTTP API, run history UI, dry-run preview UI, diff viewer | Web actions map exactly to kernel services and create same operation records | CLI and web produce identical operation payloads for same service call |
| Billing and entitlements | 2 weeks | `billing-stripe`, entitlements provider, webhook handling, safe plan gating | Subscription flow verified with retries, duplicate handling, and rollback | Zero duplicate side effects in replay tests |
| Upgrade machinery | 2 weeks | Upgrade plan/apply, provider migration rules, dual-run compatibility window | Auth provider migration demo completes with dry-run, verification, promotion, rollback | Upgrade failure rollback is deterministic and audited |

This sequencing reflects the architecture and operator-surface requirements in the uploaded docs and the foundational importance of tenant context and managed identity in SaaS guidance. It also keeps billing in the second wave, where Stripe’s operational complexity belongs. fileciteturn3file0 fileciteturn3file1 citeturn7view0turn5view0turn5view1turn6view1turn14view0

### Worked example with Todo, built as a multi-tenant web app

This example proves the minimal SaaS path: workspace tenancy, built-in JWT auth for local proving, and basic RBAC. AWS’s SaaS Lens supports making tenant context first-class, and Azure’s identity guidance supports keeping app-specific authorization data in the application tier. That makes this combination the correct first proving stack even if a future migration moves authentication to a managed external IdP. citeturn7view0turn5view0turn5view1

**Blueprint fragment**

```json
{
  "slug": "todo",
  "productType": "saas-web",
  "tenantDetail": {
    "provider": "tenant-workspace-core",
    "tenantModel": "workspace",
    "isolation": "row-level",
    "requirements": { "needsTenantContext": true }
  },
  "authDetail": {
    "provider": "auth-jwt-builtin",
    "sessionModel": "stateless-jwt",
    "requirements": { "needsAuth": true }
  },
  "rbacDetail": {
    "provider": "rbac-basic",
    "roles": ["owner", "admin", "member", "guest"],
    "requirements": { "needsRbac": true }
  },
  "billingDetail": {
    "provider": "billing-none",
    "requirements": { "needsBilling": false }
  }
}
```

**Command sequence**

```bash
npm run mfg -- blueprint validate --slug todo --blueprint configs/apps/todo/product.blueprint.json --strict
npm run mfg -- components compose --slug todo --blueprint configs/apps/todo/product.blueprint.json --line configs/apps/todo/line.recipe.json --dry-run
npm run mfg -- product scaffold --slug todo --plan runs/RUN-2026-05-20-0101/component-plan.json --output products/todo --snapshot
npm run mfg -- verification run --slug todo --profile definitions/hardness/saas-web.hardness.json
npm run mfg -- promotion approve --slug todo --run RUN-2026-05-20-0101 --approver you@example.com
```

**Expected component selections**

```json
{
  "selections": [
    { "capability": "tenant-context", "componentId": "tenant-workspace-core" },
    { "capability": "auth", "componentId": "auth-jwt-builtin" },
    { "capability": "rbac", "componentId": "rbac-basic" },
    { "capability": "billing", "componentId": "billing-none" }
  ]
}
```

**Expected generated artifacts**

```text
products/todo/
  api/
    src/middleware/tenant-context.ts
    src/middleware/require-auth.ts
    src/authorization/rbac.ts
    src/routes/auth.ts
    .env.example
  web/
    src/routes/login.tsx
    src/routes/workspaces/[workspaceId]/index.tsx
```

The essential verification focus here is not “does login work at all,” but “does tenant context flow correctly, does role checking happen at the app tier, and do cross-tenant requests fail.” That is the SaaS foundation. citeturn7view0turn5view1turn16view1

### Worked example with billing added through Stripe

This example starts from the verified Todo product and adds billing safely. The reason it comes second is operational, not theoretical: Stripe states that subscriptions are managed through webhook events because much of the activity is asynchronous, webhook signatures must be verified, duplicate events can occur, retries can continue for days, and event ordering is not guaranteed. Outbound POST operations should also use idempotency keys. citeturn6view1turn6view0turn6view2turn14view0turn14view1

**Blueprint delta**

```json
{
  "billingDetail": {
    "provider": "billing-stripe",
    "mode": "subscription",
    "plans": ["free", "pro"],
    "requirements": { "needsBilling": true }
  },
  "entitlementDetail": {
    "provider": "entitlements-openfeature",
    "requirements": { "needsEntitlements": true }
  }
}
```

**Command sequence**

```bash
npm run mfg -- blueprint validate --slug todo --blueprint configs/apps/todo/product.blueprint.json --strict
npm run mfg -- components compose --slug todo --blueprint configs/apps/todo/product.blueprint.json --line configs/apps/todo/line.recipe.json --dry-run
npm run mfg -- product scaffold --slug todo --plan runs/RUN-2026-05-20-0201/component-plan.json --output products/todo --snapshot
npm run mfg -- verification run --slug todo --profile definitions/hardness/saas-web.hardness.json
```

**Expected new artifacts**

```text
products/todo/api/src/routes/stripe-webhook.ts
products/todo/api/src/services/billing/stripe-client.ts
products/todo/api/src/services/billing/subscription-state.ts
products/todo/api/src/services/entitlements/evaluate.ts
products/todo/api/.env.example
```

**Expected env additions**

```text
STRIPE_SECRET_KEY=
STRIPE_WEBHOOK_SECRET=
STRIPE_PRICE_PRO=
STRIPE_PORTAL_CONFIGURATION_ID=
```

**Required webhook behavior**

```mermaid
flowchart LR
  Stripe[Stripe event] --> Verify[Verify signature]
  Verify --> Dedupe[Check event.id or object+type dedupe]
  Dedupe --> Queue[Enqueue async handling]
  Queue --> Update[Update subscription state]
  Update --> Entitl[Refresh entitlements]
  Entitl --> Audit[Record audit and telemetry]
```

**Minimum safe webhook pseudocode**

```ts
async function handleStripeWebhook(rawBody: string, signature: string) {
  const event = verifyStripeSignature(rawBody, signature, process.env.STRIPE_WEBHOOK_SECRET!);
  if (await alreadyProcessed(event.id)) return { status: 200, deduped: true };

  await markProcessed(event.id);
  await enqueue("billing.webhook", { eventId: event.id, type: event.type, objectId: event.data.object.id });
  return { status: 200 };
}
```

The key point is that billing is not “charge the card and move on.” It is state synchronization under retries, duplication, and asynchronous update semantics. That is why it belongs after tenancy, auth, RBAC, and audit logging are already stable. citeturn14view0turn14view1turn6view2

### Worked example with auth provider migration

This example migrates from `auth-jwt-builtin` to `auth-auth0`. Microsoft explicitly warns that building and operating your own identity system is complex, risky, and usually the wrong trade-off for multitenant systems. The migration therefore moves credentials and authentication ceremony to a managed IdP while preserving app-tier tenant membership and authorization logic. citeturn5view0turn5view1

**Upgrade plan command**

```bash
npm run mfg -- upgrade plan \
  --slug todo \
  --component auth \
  --from auth-jwt-builtin@1.2.0 \
  --to auth-auth0@2.0.0
```

**Expected plan summary**

```console
[upgrade] component=auth
[upgrade] current=auth-jwt-builtin@1.2.0
[upgrade] target=auth-auth0@2.0.0
[upgrade] mode=breaking-provider-migration
[upgrade] requires:
  - new env vars AUTH0_DOMAIN, AUTH0_CLIENT_ID, AUTH0_CLIENT_SECRET
  - replacement of login route
  - token-verification middleware swap
  - verification profile stage "auth-migration"
[upgrade] snapshot required: yes
```

**Dry-run apply**

```bash
npm run mfg -- upgrade apply \
  --slug todo \
  --plan runs/RUN-2026-05-20-0301/upgrade-plan.json \
  --dry-run
```

**Expected dry-run output**

```console
PLAN (upgrade auth for todo)

Files to create:
  + api/src/auth/auth0-client.ts
  + api/src/routes/auth0-callback.ts

Files to modify:
  ~ api/src/middleware/require-auth.ts
  ~ web/src/routes/login.tsx
  ~ api/.env.example

Files to delete:
  - api/src/auth/jwt.ts
  - api/src/routes/auth.ts

No changes have been applied.
```

**Safe migration steps**

```mermaid
flowchart LR
  Plan[Create upgrade plan] --> Snap[Create snapshot]
  Snap --> Dry[Dry-run scaffold]
  Dry --> Apply[Apply migration]
  Apply --> Verify[Run auth-migration verification]
  Verify --> Promote[Promote if green]
  Verify --> Rollback[Rollback if red]
```

**Post-migration verification focus**

The checks here are not only “can users log in with Auth0.” They must also prove that tenant claims are present, tenant switching works predictably if enabled, authorization data remains correct in the application tier, and no stale JWT-only path is still trusted. Azure’s guidance explicitly distinguishes managed authentication from application-based authorization and warns against building the identity system yourself. citeturn5view0turn5view1

**Rollback path**

```bash
npm run mfg -- rollback apply \
  --slug todo \
  --to-run RUN-2026-05-20-0299 \
  --reason "Auth0 tenant-claim verification failed"
```

That is the right model for risky provider migrations: plan, snapshot, dry-run, apply, verify, promote, or restore. No hand-waving, no invisible edits, and no silent partial upgrades.