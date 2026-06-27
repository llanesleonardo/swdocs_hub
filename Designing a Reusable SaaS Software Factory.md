# Designing a Reusable SaaS Software Factory

## Executive Summary

Your core problem is not that you lack ideas. It is that you are trying to standardize too many layers at once: products, factories, assembly lines, components, providers, operator surfaces, and deployment targets. The right correction is to narrow the architecture around a single **factory kernel**, a single **component catalog**, and one **golden-path assembly line** first. Your own requirements already point in that direction: a monorepo split into definitions, components, artifacts, kernel, assembly line, operator surfaces, and outputs, with both CLI and web surfaces calling the same kernel and writing to the same registry and telemetry. fileciteturn0file0 fileciteturn0file1

The cleanest first scope is this: build a **headless, contract-first factory kernel in TypeScript/Node**, expose it through a **console operator** first and a **web control plane** second, and deliver one product family first: **`saas-web`**. Within that line, build only five reusable capability components first: **auth**, **RBAC**, **persistence**, **logging/telemetry**, and **billing**. Everything else should be deferred until those five have stable contracts, tests, verification hooks, and upgrade paths. Node’s package model gives you explicit package boundaries through `package.json` `"type"` and `"exports"`, while npm workspaces give you first-class monorepo support and root-level dependency overrides; React’s own docs position React as a UI library rather than a complete app framework and recommend a full-stack framework such as Next.js when routing and data fetching are needed. citeturn0search0turn0search4turn0search1turn0search9turn1search0turn9search0

The most important conceptual shift is this: a **component is not just a template**. In your factory, a reusable component should be defined as **contract + provider implementation + materializer + verifier + upgrade policy**. That is what makes a component consumable by many different assembly lines. Auth, billing, RBAC, and persistence should therefore be headless capability units first, with line-specific adapters later for web, CLI, desktop, and game packages. This matches your stated requirement that components expose stable contracts, manifests, materializers, verification profiles, telemetry conventions, and upgrade policies. fileciteturn0file0

For the operator surfaces, the factory should behave like an auditable control plane, not a bag of scripts. Your uploaded requirements are right to insist that every impactful operation becomes an operation record, every major command has dry-run/plan mode, and every change can be inspected through file views and diffs. That should become non-negotiable architecture, not a convenience feature. fileciteturn0file1

## Assumptions and Design Principles

The following assumptions are open-ended in your request, so this report makes them explicit and uses them to keep the plan scoped rather than vague.

| Dimension | Assumption used in this report | Why this assumption is reasonable |
|---|---|---|
| Primary implementation language | TypeScript on Node.js | Your current prototype is already npm-runnable, and the same ecosystem spans CLI, Next.js/React web apps, Electron desktop apps, and many auth/billing libraries. Node and npm provide explicit package boundaries, workspaces, lockfiles, and packaging flows that fit a component catalog well. citeturn0search0turn0search1turn6search0 |
| Initial operator model | One primary technical operator, with later multi-user support | Your current prototype is still CLI-first and draft-like; local-first design lowers architectural overhead before you harden shared state and permissions. Your own requirements position the CLI as primary for technical users, with the web app as a visual control plane over the same kernel. fileciteturn0file0 |
| Initial deployment model | Local development, local Docker, and simple PaaS/VM providers before Kubernetes | Docker recommends multi-stage builds and Compose’s current specification is the recommended format for declaring services, networks, and volumes. Kubernetes Deployments, Jobs, CronJobs, and CRDs are powerful but add another control plane and should be a later provider, not your first factory dependency. Your own requirements also explicitly place Kubernetes in later phases rather than making it the default. citeturn0search2turn0search10turn5search3turn0search3turn7search0turn7search1turn7search18 fileciteturn0file0 |
| Initial product focus | `saas-web` first, `console-app` second, `desktop-app` third, `game` adapters later | This keeps the first assembly line close to your stated immediate interest while still preserving the larger “many factories, many lines” vision. React plus Next.js gives a strong first web line, Electron gives a later desktop line, and Unity’s package model gives a future game line integration seam. citeturn1search0turn9search0turn1search9turn1search13turn1search2 |
| State and registry | Filesystem plus local SQLite first; move to Postgres when multi-operator concurrency matters | SQLite WAL supports concurrent readers and one writer on the same machine, but it is a poor fit for network filesystems and shared multi-node state. That makes it good for local-first registry/event storage, but not the final shared backend. citeturn10search3 |

From those assumptions, five design principles fall out.

**Keep the kernel headless.** The CLI and the web app must be thin shells over the same application services. That aligns with your requirements and keeps composition, scaffolding, verification, registry writes, and telemetry consistent regardless of whether the action came from CLI, web, or an agent. fileciteturn0file0 fileciteturn0file1

**Separate capability reuse from surface reuse.** Auth, billing, RBAC, persistence, logging, and notifications are capability components. React widgets, Electron preload bridges, CLI prompts, and Unity editor panels are surface adapters. Mixing those into one definition is what creates “messy idea” gravity. React’s docs explicitly frame React as UI composition rather than an app architecture, Electron’s docs explicitly separate main and renderer processes with isolated preload bridges, and Unity’s docs make reusable packages the official packaging seam. citeturn1search12turn1search0turn1search17turn1search5turn1search13turn1search2

**Use declarative documents for intent and resolved plans.** JSON Schema Draft 2020-12 is strong for versioned configuration because it formalizes dialects, vocabularies, and validation output shapes; OpenAPI gives you a standard API description for the web operator and generated SDKs. citeturn5search0turn5search16turn5search1turn5search5

**Do not trust implicit dependency behavior.** npm’s lockfile captures the exact dependency tree, and root-level `overrides` are how you force dependency corrections across the workspace. Stable internal packages then get SemVer and release channels through dist-tags. citeturn6search0turn0search9turn5search2turn6search3

**Every meaningful factory action must be previewable, logged, diffable, and attributable.** Your own transparency requirements are dead right here: operation records, dry runs, planned changes, and file diffs are what turn the factory from “script pile” into “controlled manufacturing system.” fileciteturn0file1

## Reference Architecture and Component Taxonomy

The right mental model for your “car assembly” analogy is not “a factory builds apps from random scripts.” It is “a factory kernel composes **versioned capabilities** into **line-specific products** through deterministic plans, generators, checks, and packaging providers.” A useful factory therefore has three architectural layers: **definitions**, **kernel**, and **line adapters**. Your uploaded requirements already describe that separation clearly; the missing move is to make it the only allowed model rather than one of several competing mental models. fileciteturn0file0

A workable taxonomy is below.

| Factory concept | Meaning in your architecture | Good examples | What it should not mean |
|---|---|---|---|
| Capability component | Reusable business/system capability with a stable contract | auth, billing, RBAC, persistence, notifications, logging | A full product template |
| Contract package | Stable schemas, TypeScript interfaces, API descriptions, event shapes | `AuthContract`, `BillingWebhookEvent`, `RbacPolicy` | Vendor-specific code |
| Provider implementation | Concrete vendor/runtime implementation of a capability | Auth0, Keycloak, Stripe, SQLite, Postgres, local-filesystem | The capability definition itself |
| Materializer | Generator that writes product-local files/configs for a target line | Next.js auth routes, Express middleware, Electron preload bridge | Shared runtime logic |
| Surface adapter | Line-specific UI or UX wrapper around a headless capability | React admin table, CLI prompt set, Electron menu action, Unity editor window | The reusable headless capability |
| Verifier | Automated or human-gated checks and evidence collectors | auth smoke test, webhook replay check, tenancy check, ASVS mapping | App runtime code |
| Deploy provider | Packaging and deployment logic for a target environment | Docker local, Vercel, Railway, VM/SSH, Kubernetes | Business capability logic |
| Artifact | Immutable output emitted by the line | blueprint, plan lock, scaffold diff, verification report, image digest, installer | A mutable working directory |

The first implementation rule should be brutally simple: **every promoted capability must have a contract package before it has a provider package**. That prevents “Auth0 package” or “Stripe package” from becoming the architecture. Auth is the capability; Auth0 is just one provider. Billing is the capability; Stripe is just one provider. That matters because Auth0’s docs frame organizations and multi-tenancy as explicit architectural concerns, Auth.js documents RBAC as a concern tied to session strategy, and Keycloak exposes roles, clients, and configuration through an admin console and Admin REST API. Those are implementation choices that should sit behind a capability contract, not define it. citeturn2search1turn2search13turn2search8turn2search2turn2search10

The same logic applies to billing. Stripe’s subscription documentation makes it clear that modern subscription billing is asynchronous, webhook-driven, and lifecycle-heavy. So your billing component contract must include synchronous actions such as pricing and checkout initiation **and** asynchronous responsibilities such as webhook ingestion, signature verification, retry handling, and subscription state reconciliation. If you reduce billing to “create checkout URL,” the component is architecturally underspecified. citeturn1search3turn1search7turn1search11turn1search19

For observability, treat logging as too small a word. The reusable capability should be **telemetry**, with logs, metrics, traces, and correlation IDs. OpenTelemetry’s JavaScript docs cover all three signal types and explicitly support a blend of auto-instrumentation and manual instrumentation, which is the right model for a factory kernel that has both framework-level and domain-specific events. citeturn2search3turn2search15turn2search7turn2search11

The architecture below is the recommended baseline.

```mermaid
flowchart LR
    CLI[CLI Operator]
    WEB[Web Control Plane]
    AGENT[Agent or MCP Client]

    CLI --> KERNEL[Factory Kernel API]
    WEB --> KERNEL
    AGENT --> KERNEL

    KERNEL --> CATALOG[Component Catalog]
    KERNEL --> PLANNER[Composer and Resolver]
    KERNEL --> SCAFFOLDER[Scaffolder and Materializers]
    KERNEL --> VERIFIER[Verifier and Gates]
    KERNEL --> REGISTRY[Registry and Telemetry]
    KERNEL --> PACKAGER[Package and Deploy Providers]

    CATALOG --> CONTRACTS[Contract Packages]
    CATALOG --> PROVIDERS[Provider Packages]
    CATALOG --> TEMPLATES[Templates and Artifacts]

    VERIFIER --> HARDNESS[Hardness Profiles and Standards]
    SCAFFOLDER --> OUTPUT[Generated Product Workspace]
    PACKAGER --> OUTPUT
    REGISTRY --> OUTPUT
```

This diagram matches the spirit of your requirements: one kernel, one registry, two operator surfaces, pluggable components/providers, and generated outputs tracked through deterministic runs. fileciteturn0file0 fileciteturn0file1

## Contracts, Schemas, Versioning, and Dependency Management

Use one schema strategy for all declarative factory documents: **JSON Schema Draft 2020-12**. Use one API description strategy for the web operator and any remotely callable kernel services: **OpenAPI 3.1**. JSON Schema 2020-12 is appropriate because it formalizes dialects and vocabularies; OpenAPI is appropriate because it standardizes paths, components, and webhooks and is designed to support tooling such as documentation and code generation. citeturn5search0turn5search16turn5search1turn5search13

A component should expose interfaces at four layers.

| Interface layer | Owner | Stability target | Typical artifacts |
|---|---|---|---|
| Declarative contract | Definitions team / package | Highest | JSON Schema, OpenAPI fragments, TS types |
| Kernel plugin API | Kernel team | High | `plan()`, `apply()`, `verify()`, `upgrade()` |
| Runtime API | Capability team | High | SDK methods, events, adapters |
| Materializer API | Line adapter team | Medium | generators, templates, file patches |
| Verification interface | Quality/security team | High | checks, evidence, waivers, gate outputs |

A practical TypeScript kernel API for components can be small:

```ts
export interface FactoryComponent<TConfig = unknown, TOutputs = unknown> {
  manifest: ComponentManifest<TConfig>;
  plan(ctx: PlanContext<TConfig>): Promise<PlannedChange[]>;
  apply(ctx: ApplyContext<TConfig>): Promise<TOutputs>;
  verify?(ctx: VerifyContext<TConfig, TOutputs>): Promise<VerificationResult[]>;
  upgrade?(ctx: UpgradeContext<TConfig>): Promise<UpgradePlan>;
}

export interface FactoryPlugin {
  id: string;
  appliesTo?: { lines?: string[]; stages?: string[] };
  beforeStage?(ctx: StageContext): Promise<void>;
  afterStage?(ctx: StageContext): Promise<void>;
  onArtifact?(artifact: ArtifactRecord): Promise<void>;
  onError?(ctx: StageContext, error: unknown): Promise<"abort" | "retry" | "continue">;
}
```

That is enough to keep composition, scaffolding, verification, and upgrades explicit without prematurely inventing a giant SDK.

A good manifest format is Kubernetes-like in shape, not because this is a Kubernetes project, but because `apiVersion/kind/metadata/spec` has proven to be readable, evolvable, and tooling-friendly. Kubernetes’ resource model is declarative, and CRDs later give you a path to modeling factory runs as custom resources if you ever decide to run the factory as a cluster-native control plane. citeturn0search3turn7search2turn7search6turn7search18

Proposed component manifest schema example:

```json
{
  "$schema": "https://json-schema.org/draft/2020-12/schema",
  "$id": "https://factory.example/schemas/component-manifest.schema.json",
  "type": "object",
  "required": ["apiVersion", "kind", "metadata", "spec"],
  "properties": {
    "apiVersion": { "const": "factory/v1alpha1" },
    "kind": { "const": "ComponentManifest" },
    "metadata": {
      "type": "object",
      "required": ["name", "capability", "version", "contractVersion"],
      "properties": {
        "name": { "type": "string" },
        "capability": { "type": "string" },
        "version": { "type": "string" },
        "contractVersion": { "type": "string" },
        "stability": { "enum": ["experimental", "beta", "stable", "deprecated"] },
        "lineTargets": {
          "type": "array",
          "items": { "type": "string" }
        },
        "owner": { "type": "string" },
        "tags": {
          "type": "array",
          "items": { "type": "string" }
        }
      },
      "additionalProperties": false
    },
    "spec": {
      "type": "object",
      "required": ["package", "configSchemaRef", "dependencies", "outputs"],
      "properties": {
        "package": {
          "type": "object",
          "required": ["name", "entrypoint"],
          "properties": {
            "name": { "type": "string" },
            "entrypoint": { "type": "string" }
          },
          "additionalProperties": false
        },
        "configSchemaRef": { "type": "string" },
        "dependencies": {
          "type": "array",
          "items": { "type": "string" }
        },
        "peerComponents": {
          "type": "array",
          "items": { "type": "string" }
        },
        "env": {
          "type": "array",
          "items": {
            "type": "object",
            "required": ["name", "required"],
            "properties": {
              "name": { "type": "string" },
              "required": { "type": "boolean" },
              "secret": { "type": "boolean" }
            },
            "additionalProperties": false
          }
        },
        "outputs": {
          "type": "array",
          "items": { "type": "string" }
        },
        "verifies": {
          "type": "array",
          "items": { "type": "string" }
        },
        "upgradePolicy": {
          "type": "object",
          "properties": {
            "supportsInPlace": { "type": "boolean" },
            "breakingSince": { "type": "string" }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    }
  },
  "additionalProperties": false
}
```

Proposed assembly-line config example:

```yaml
apiVersion: factory/v1alpha1
kind: AssemblyLine
metadata:
  name: saas-web
  version: 1.0.0
spec:
  productType: saas-web
  defaults:
    runtime: node
    packageManager: npm
  stages:
    - id: intent
      title: Capture intent
      plugin: core.intent
      inputs: [blueprint]
      outputs: [normalized-blueprint, traceability-map]
      gates: [blueprint-valid]

    - id: compose
      title: Resolve capability plan
      plugin: core.compose
      inputs: [normalized-blueprint, component-catalog]
      outputs: [component-plan.lock.json]
      gates: [dependencies-resolved, contract-compatible]

    - id: scaffold
      title: Materialize product
      plugin: core.scaffold
      inputs: [component-plan.lock.json]
      outputs: [workspace-tree, scaffold-log, diff-report]
      gates: [filesystem-transaction-complete]

    - id: verify
      title: Verify hardness profile
      plugin: core.verify
      inputs: [workspace-tree, hardness-profile]
      outputs: [verification-report, evidence-bundle]
      gates: [required-checks-pass]

    - id: package
      title: Build distributables
      plugin: core.package
      inputs: [workspace-tree]
      outputs: [npm-package, docker-image]
      gates: [artifacts-signed]

    - id: deploy
      title: Deploy to selected provider
      plugin: deploy.provider
      inputs: [docker-image, deploy-target]
      outputs: [deployment-receipt]
      optional: true
```

The metadata model should be explicit rather than implied by folders.

| Entity | Minimum key fields | Why it exists |
|---|---|---|
| Product | `productId`, `productType`, `owner`, `status` | The thing being manufactured |
| Blueprint | `blueprintId`, `schemaVersion`, `revision`, `source` | The captured intent |
| Component | `componentId`, `capability`, `contractId` | Catalog identity |
| ComponentRelease | `componentId`, `version`, `stability`, `checksum` | Immutable release unit |
| ProviderRelease | `providerId`, `version`, `supportsContractRange` | Vendor/runtime implementation |
| AssemblyLine | `lineId`, `productType`, `version` | Ordered process definition |
| FactoryRun | `runId`, `actor`, `dryRun`, `command`, `result` | Auditable operation record |
| StageRun | `runId`, `stageId`, `status`, `duration` | Bottleneck and evidence analysis |
| Artifact | `artifactId`, `type`, `uri`, `checksum`, `producer` | Immutable outputs |
| HardnessCheck | `checkId`, `category`, `automationLevel`, `standardRef` | Production-readiness criteria |
| Need | `needId`, `priority`, `source` | External requirement |
| TraceLink | `needId`, `checkId`, `stageId` | Demonstrable traceability |

```mermaid
erDiagram
    PRODUCT ||--o{ BLUEPRINT : has
    PRODUCT ||--o{ FACTORY_RUN : executes
    ASSEMBLY_LINE ||--o{ STAGE_RUN : defines
    FACTORY_RUN ||--o{ STAGE_RUN : contains
    COMPONENT ||--o{ COMPONENT_RELEASE : versions
    COMPONENT_RELEASE ||--o{ ARTIFACT : emits
    PRODUCT ||--o{ ARTIFACT : produces
    NEED ||--o{ TRACE_LINK : maps
    HARDNESS_CHECK ||--o{ TRACE_LINK : proves
```

Versioning should be strict and boring. Use **SemVer** for packages and contracts, because the entire point of SemVer is to make compatibility legible and avoid dependency hell. That means MAJOR for breaking contract changes, MINOR for backward-compatible additions, and PATCH for fixes. Keep `0.x` only during real instability; once a capability is shared by more than one assembly line, it should be treated as a public API and moved toward `1.0.0`. Use npm dist-tags for channels such as `latest`, `beta`, and `canary`, and persist exact resolutions in a `component-plan.lock.json` plus the workspace `package-lock.json`. citeturn5search2turn5search14turn6search3turn6search0

Dependency management should follow hard layering rules:
- contracts and definitions import nothing from providers;
- providers import contracts, not other providers;
- materializers import templates and contracts, not generated app code;
- generated products may consume runtime packages, but never factory kernel packages;
- only the workspace root owns npm `overrides`;
- every internal package exposes only approved entry points through `"exports"` and declares `"type"` explicitly. citeturn0search0turn0search4turn0search9

For release integrity, commit the lockfile, publish internal component packages with provenance, and attach attestations to container images and CI artifacts. npm supports provenance statements and trusted publishing, GitHub Actions supports artifact attestations using Sigstore, and Docker BuildKit can emit build attestations attached to images. That gives you the traceability story a true factory needs. citeturn8search0turn8search12turn8search1turn8search5turn8search10

## Assembly Lines, Pipelines, and Operator Surfaces

Your requirements already define the basic manufacturing flow correctly: capture intent, compose components, scaffold product, configure environment, verify against hardness, deploy, and feed knowledge back into the system. They also define deterministic composer/scaffolder/verifier/registry services and require transparent operation histories, dry runs, planned changes, and file diffing. That should be the backbone of the system, not an optional enhancement. fileciteturn0file0 fileciteturn0file1

A useful step decomposition is below.

| Stage | Inputs | Internal work | Outputs | Example artifacts and gates |
|---|---|---|---|---|
| Intent capture | raw brief, customer needs, operator answers | normalize language, validate schema, assign product type, attach trace IDs | `blueprint.json`, `needs.json`, `traceability.seed.json` | Gate: schema-valid |
| Composition | blueprint, catalog, compatibility matrix | resolve contract/provider versions, dependency DAG, target line, deploy provider | `component-plan.lock.json` | Gate: no cycles, contract-compatible |
| Scaffolding | plan lock, templates, materializers | transactional file writes, patch generation, env example synthesis | workspace tree, scaffold log, diff report | Gate: transactional write complete |
| Environment configuration | env refs, secrets map, local target | create `.env.example`, secret references, Docker/Compose files, local runtime config | env contract, local run recipe | Gate: required env satisfied |
| Verification | workspace, hardness profile, standards map | run tests, static checks, webhook replay, human approvals, evidence bundling | verification report, evidence bundle | Gate: required severity threshold met |
| Packaging | workspace, line target | build npm package, SEA binary, Docker image, Electron installer, Unity package, depending on line | package metadata, digests, installers | Gate: artifact reproducible |
| Deployment | package, deploy provider | local Docker, VM/SSH, PaaS, later Kubernetes deployment abstractions | deployment receipt, endpoint metadata | Gate: health check passes |
| Feedback and knowledge | errors, operator notes, telemetry | aggregate patterns, propose catalog fixes, suggest new prechecks | error record, pattern record, backlog item | Gate: human review for catalog/standards changes |

That sequence maps well to your existing terminology of stream phases, black-box steps, sprints, tasks, hardness checks, registry, and knowledge feedback. fileciteturn0file0

The operator surfaces should expose exactly the same underlying operations. Your web app should not reimplement business logic; it should call the same kernel services the CLI uses. The uploaded transparency requirements go further and define how those operations must behave: operation records with actor/command/args/dry-run/planned changes/result, preview-before-apply, and file view/diff from both surfaces. That is the right model, and I would adopt it exactly. fileciteturn0file1

Recommended CLI surface:

```bash
mfg blueprint init invoice-manager --type saas-web
mfg compose invoice-manager --line saas-web --dry-run
mfg compose invoice-manager --line saas-web --apply
mfg scaffold invoice-manager --dry-run
mfg scaffold invoice-manager --apply
mfg verify invoice-manager --profile saas-web
mfg package invoice-manager --format npm
mfg package invoice-manager --format docker
mfg deploy invoice-manager --provider docker-local
mfg history invoice-manager
mfg file show invoice-manager src/auth/index.ts
mfg file diff invoice-manager src/auth/index.ts
mfg feedback create invoice-manager --component billing --severity high
```

Recommended web API surface:

| Method | Endpoint | Purpose |
|---|---|---|
| `POST` | `/api/v1/products` | Create product record and first blueprint revision |
| `POST` | `/api/v1/products/{productId}/compose` | Resolve component plan; support `dryRun=true` |
| `POST` | `/api/v1/products/{productId}/scaffold` | Materialize files; support preview/apply |
| `POST` | `/api/v1/products/{productId}/verify` | Execute hardness profile and return evidence |
| `POST` | `/api/v1/products/{productId}/package` | Build requested artifacts |
| `POST` | `/api/v1/products/{productId}/deploy` | Deploy through selected provider |
| `GET` | `/api/v1/products/{productId}/operations` | Activity feed and audit trail |
| `GET` | `/api/v1/products/{productId}/files` | Read-only file browser |
| `GET` | `/api/v1/products/{productId}/diff` | Diff current vs scaffolded or previous revision |
| `POST` | `/api/v1/feedback` | Structured human feedback and error records |

OpenAPI is the right way to describe those endpoints because it formalizes API documents and supports documentation/code-generation tooling. citeturn5search1turn5search5

For orchestration, start small. Run the kernel in-process for the CLI, and via a thin API plus background worker for the web app. Put long-running packaging/deploy/verify tasks onto a local worker queue or containerized worker runner. Only after you have stable stage contracts should you consider Kubernetes-native orchestration. At that later point, Deployments fit long-lived services, Jobs fit run-to-completion work, CronJobs fit scheduled tasks, and CRDs fit factory-specific resources such as `ProductRun` or `VerificationJob`. citeturn0search3turn7search0turn7search1turn7search6turn7search18

One more hard requirement: the **artifact model must be immutable**. That means each run emits typed artifacts such as blueprint revision, plan lock, diff report, verification report, image digest, package file, and deployment receipt. Mutate the working tree if you must, but never mutate the run history. That is what makes rollback, blame, and upgrade safety possible.

## Technology Stack and Delivery Tradeoffs

The best first stack is not the theoretically pure one; it is the one that maximizes reuse across your immediate factory surfaces without locking you out of future lines.

| Stack option | Fit for your situation | Strengths | Liabilities | Primary-source signals |
|---|---|---|---|---|
| **Unified TypeScript kernel with Next.js web control plane** | **Best initial fit** | One language across kernel, CLI, web operator, and many generated web/desktop targets; npm workspaces and Node package exports fit monorepo components; Next.js App Router is designed for full-stack React apps. | Long-running jobs should still live in workers rather than inside UI request handlers. | Node packages and `"exports"`/`"type"` support package boundaries; npm workspaces support monorepos; React is a library and Next.js App Router is a full-stack file-system router. citeturn0search0turn0search1turn1search0turn9search0turn9search4 |
| **Split UI/API on Vite + React + Express or Nest** | Strong fallback if you want hard separation | Vite works in monorepos and out-of-root dependency setups; Express is lightweight and middleware-oriented; Nest supports workspace/monorepo mode and promotes modularity. | More moving parts earlier; duplication risk if the API and CLI both wrap the kernel differently. | Vite explicitly supports monorepo use; Express is built around routing and middleware; Nest monorepo mode supports reusable project-wide artifacts. citeturn9search1turn9search6turn9search3 |
| **Polyglot kernel from day one** | Poor initial fit | Maximum freedom per target platform. | Cognitive load, release complexity, and dependency coordination rise sharply; SemVer exists partly to reduce that kind of dependency hell. | SemVer explicitly frames dependency hell as the problem versioning is meant to reduce. citeturn5search2turn5search14 |

For the **factory web app**, I recommend **Next.js for the UI**, but not “Next.js alone.” Use it as the control-plane frontend and API edge; keep the real composition/scaffold/verify/deploy work in shared kernel packages and worker services. React’s own docs make clear that React is a library, and Next’s App Router is intentionally built to provide the full-stack app model React itself does not prescribe. citeturn1search0turn9search0turn9search4

For the **desktop line**, Electron is the pragmatic later choice because its process model cleanly separates privileged main-process behavior from renderer UI; renderer processes do not run Node by default, and context isolation plus preload/contextBridge is the supported secure pattern. Electron’s own packaging docs recommend Electron Forge for packaging and distribution. citeturn1search17turn1search13turn1search5turn4search2turn4search3turn4search10

For the **game line**, treat Unity as a separate delivery line that consumes the same business/service contracts through APIs and SDKs. Unity’s Package Manager is the official package system and supports custom reusable packages, which makes it the correct seam for line-specific packages rather than trying to share web or Node runtime packages directly. citeturn1search2turn1search14

Packaging format choices should also be explicit.

| Packaging format | Best use in your factory | Advantages | Limitations | Primary-source signals |
|---|---|---|---|---|
| **Private npm package** | Primary format for contracts, headless components, materializers, CLI packages | Native fit for Node/TypeScript monorepo; versioned; easy workspace development. | Not the right final deployment format for services by itself. | npm supports workspaces, lockfiles, publishing, and dist-tags. citeturn0search1turn6search0turn6search3 |
| **`npm pack` tarball** | Immutable handoff bundle, air-gapped tests, previewable package artifact | Good for deterministic packaging and trial installs. | Operationally clunkier than registry-based distribution. | `npm pack` creates a tarball and supports dry-run behavior. citeturn6search2turn6search10 |
| **Container image** | Primary runtime packaging for deployable services and workers | Standard deployment unit; strong fit with Docker Compose and later Kubernetes. | Requires container runtime and separate deployment logic. | Docker recommends multi-stage builds; Compose defines service/network/volume runtime config. citeturn0search2turn0search10turn5search3turn5search11 |
| **Helm chart** | Later Kubernetes deploy-provider packaging | Good when Kubernetes becomes a first-class deploy target. | Overkill before Kubernetes is actually needed. | Helm charts are a formal package format for related Kubernetes resources. citeturn3search5turn3search14 |
| **Node single executable** | Optional later packaging for standalone console apps | Convenient distribution to systems without Node installed. | Still under active development in Node docs; not the safest first packaging path. | Node supports single executable applications, but marks the feature as active development stability. citeturn4search0 |
| **Electron Forge installer** | Desktop operator or generated desktop apps | Recommended by Electron docs; handles packaging, installers, and publishing. | Desktop-specific complexity: signing, installers, OS packaging. | Electron docs recommend Forge; Forge handles package/make/publish lifecycle. citeturn4search2turn4search3turn4search19 |
| **Unity UPM package** | Game-line adapters, SDKs, editor tooling | Official Unity packaging seam for reusable scripts/assets/plugins. | Only meaningful inside the Unity ecosystem. | Unity Package Manager is the official package manager and supports custom packages. citeturn1search2 |

CI/CD is another place where you should choose one path first, not three.

| CI/CD approach | Best fit | Strengths | Weaknesses | Primary-source signals |
|---|---|---|---|---|
| **GitHub Actions** | Best first choice if your source hosting is GitHub | Reusable workflows, matrix jobs, and artifact attestations are a strong fit for monorepos and package/image provenance. | Less attractive if your org is deeply invested elsewhere. | GitHub Actions supports reusable workflows, matrices, and artifact attestations. citeturn3search3turn3search6turn3search18turn8search1turn8search5 |
| **GitLab CI/CD** | Best if your repo life already lives in GitLab | Parent-child and downstream pipelines are a natural fit for monorepos and split product lines. | YAML complexity grows quickly in large installations. | GitLab explicitly supports parent-child and downstream pipelines for monorepos and cross-project delivery. citeturn3search1turn3search4turn3search7turn3search13 |
| **Jenkins Pipeline** | Best when self-hosting and plugin ecosystem flexibility dominate | Mature pipeline-as-code model, shared libraries, strong Docker integration. | Highest operational burden and governance overhead. | Jenkins Pipeline is “pipeline as code,” supports Docker in pipelines, and shared libraries. citeturn11search0turn11search2turn11search8turn11search12turn11search13 |

The recommended baseline is therefore:

- **Kernel:** TypeScript/Node, private npm workspace packages.
- **Console operator:** same kernel, CLI-first.
- **Web operator:** Next.js/React control plane calling the same kernel services.
- **Registry/state:** files plus SQLite locally, later Postgres.
- **Packaging:** npm packages for internals, container images for deployable services, Electron Forge for desktop line, Unity UPM for game line.
- **CI/CD:** GitHub Actions first if the repo lives on GitHub, with provenance and attestations enabled. citeturn0search0turn0search1turn6search0turn8search0turn8search1turn8search10

## Prioritized Roadmap

The roadmap below assumes a solo or small team and therefore uses **Low / Medium / High** effort instead of calendar dates.

| Priority | Milestone | Deliverables | Effort | Main risks | Exit criteria |
|---|---|---|---|---|---|
| P0 | **Freeze vocabulary and schemas** | Canonical glossary, JSON Schema set for blueprint/component/assembly-line/run/artifact, OpenAPI for kernel HTTP surface, naming conventions | Low | Endless renaming, overdesign | All core documents validate; `apiVersion/kind/metadata/spec` shape agreed |
| P1 | **Build kernel v1** | Composer, registry, scaffolder transaction engine, verifier shell, operation-record model, dry-run mode | Medium | Hidden side effects, filesystem corruption | One end-to-end dry-run and apply path works deterministically |
| P2 | **Promote first five capabilities** | `auth`, `rbac`, `persistence`, `telemetry`, `billing` each with contract, one provider, one verifier, one materializer | High | Components become templates only; provider lock-in | Each capability reusable across at least two sample products |
| P3 | **Harden the console operator** | Stable `mfg` CLI, plan/apply flow, history, file show/diff, feedback commands | Medium | CLI becomes business logic layer instead of surface | CLI wraps kernel only; all actions create operation records |
| P4 | **Ship the first real assembly line** | `saas-web` line with blueprint → compose → scaffold → verify → package → optional deploy | High | Trying to support all product types too early | One non-trivial SaaS web app can be generated and verified |
| P5 | **Add the web control plane** | Next.js operator app, activity feed, file browser, diff viewer, approval gates, dashboards | Medium | Reimplementing kernel logic in the web app | Web and CLI produce identical results for the same operations |
| P6 | **Add packaging and deploy providers** | `deploy-docker-local`, `deploy-paas`, build attestations, package provenance, release channels | Medium | Secrets leakage, environment drift | Generated products can be packaged and deployed repeatably |
| P7 | **Add the second product line** | `console-app` line first; Node CLI packaging default, optional SEA later | Medium | Premature desktop/game complexity | One generated console app consumes the same headless capabilities |
| P8 | **Add desktop and game adapters** | Electron surface adapters and Forge packaging; Unity UPM adapters and service SDKs | High | Leaking platform specifics back into core contracts | Desktop and game lines consume core contracts without changing them |

The implementation order inside **P2** matters. Build the five first capabilities in this order:

1. **Telemetry/logging** — because every later run, error, diff, verifier, and deploy provider depends on traceability. OpenTelemetry gives you the standard signal model. citeturn2search3turn2search15  
2. **Persistence** — because registry, operation records, and generated data layers need stable migration and storage semantics. Migration tooling such as Prisma Migrate exists precisely to formalize schema evolution rather than relying on ad hoc synchronization. citeturn10search0turn10search4turn10search8  
3. **Auth** — because multi-tenant identity boundaries define the safety envelope of SaaS products. Auth0, Auth.js, and Keycloak all reinforce that identity, organizations, and roles are first-class concerns, not late middleware. citeturn2search1turn2search8turn2search13turn2search2  
4. **RBAC** — because admin/operator surfaces and tenant-scoped permissions should be separate from raw authentication. citeturn2search8turn2search2  
5. **Billing** — because billing is operationally complex and webhook-heavy; it should be last among the first wave so the kernel already has telemetry, persistence, and auth in place. Stripe’s subscription flows are explicitly asynchronous. citeturn1search3turn1search11

If you want the blunt version: **do not build “many factories with many lines” yet**. Build **one factory kernel**, **one serious line**, **one serious operator CLI**, **one web control plane**, and **five serious reusable capabilities**. Once those parts are stable, adding a console-app line, a desktop line, or a game adapter line becomes mostly a matter of new materializers and packaging providers rather than a rewrite of the whole idea. That is the point where your software factory stops being a draft and starts being an actual manufacturing system.