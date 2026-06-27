# 06 Verification Gate Catalog

Document ID: IRP-SCAF-V6-VDD  
Version: 1.1.0  
Status: Implementation Baseline Candidate

---

# 1. Purpose

This catalog defines the first verification gates for implementation.

Verification must be bounded, deterministic, evidence-producing, and risk-oriented.

---

# 2. Gate Classes

| Gate ID | Priority | Blocking | Purpose |
|---|---|---:|---|
| `schema-validation` | CRITICAL | Yes | Validate asset, manifest, contract, provider, materializer, blueprint, template, patch, recipe, upgrade, telemetry, and verification schemas |
| `contract-integrity` | CRITICAL | Yes | Confirm APIs/events/provider expectations are complete |
| `provider-compatibility` | CRITICAL | Yes | Confirm selected provider implements required contract |
| `secret-resolution` | CRITICAL | Yes | Confirm required secrets/config keys are declared and resolvable without storing secret values in files |
| `dependency-safety` | HIGH | Yes | Detect cycles, invalid versions, missing assets |
| `overlay-determinism` | HIGH | Yes | Confirm overlay order and no recursion/conflicts |
| `deterministic-generation` | HIGH | Yes | Same inputs produce same output hash |
| `lineage-completeness` | HIGH | Yes | Confirm materializer emitted input/output lineage |
| `template-governance` | HIGH | Yes | Confirm templates declare owner, compatibility, inputs, and generated outputs |
| `patch-governance` | HIGH | Yes | Confirm patches are reversible, replayable, diff-visible, and lineage-tracked |
| `telemetry-contract` | MEDIUM | No | Confirm required events and attributes exist |
| `upgrade-safety` | HIGH | Yes | Confirm version upgrade and compatibility rules |
| `rollback-safety` | HIGH | Yes | Confirm snapshot and rollback records exist |
| `security-baseline` | HIGH | Yes | Check secrets, signed artifacts, tenant-sensitive controls |
| `runtime-smoke` | OPTIONAL | No | Optional runtime simulation |

---

# 3. Evidence Model

Each gate emits:

```json
{
  "gateId": "contract-integrity",
  "status": "passed",
  "blocking": true,
  "inputHash": "sha256:...",
  "outputHash": "sha256:...",
  "evidenceUri": "s3://...",
  "startedAt": "...",
  "completedAt": "..."
}
```

---

# 4. Waiver Rule

Blocking gates cannot be waived in MVP.

Non-blocking gates can produce warnings but must still emit evidence.

---

# 5. Starter Verification Profile

See `schemas/verification.yaml`.

---

# 6. Template and Patch Governance

Template governance and patch governance are now first-class verification concerns.

| Governance Area | Required Schema | Blocking Gate |
|---|---|---|
| Templates | `schemas/template.yaml` | `template-governance` |
| Patches | `schemas/patch.yaml` | `patch-governance` |

Patch/template governance is accepted as good, but only complete when these schemas are present and validated.
