# 07 CLI Command Specification

Document ID: IRP-SCAF-V6-CLI  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

The CLI is the first operator surface.

The CLI shall call the Kernel API. It shall not mutate assets, generated apps, registries, or snapshots directly.

---

## 2. Command Principles

| Principle | Requirement |
|---|---|
| Plan/apply separation | Mutating actions must support `--plan` before `--apply` |
| JSON output | All commands support `--json` |
| Operation ID | Every command returns or references an operation ID |
| Kernel-only mutation | CLI never bypasses the kernel |
| Dry-run support | Composition and upgrade commands support dry-run |
| Evidence visibility | Verification commands show evidence references |

---

## 3. Commands

### 3.1 Asset Commands

```bash
scaf asset validate factory-assets/auth-core
scaf asset inspect auth-core --version 1.0.0
scaf asset promote auth-core --version 1.0.0 --verification ver-001
```

### 3.2 Blueprint Commands

```bash
scaf blueprint validate blueprints/app-a.yaml
scaf blueprint plan blueprints/app-a.yaml --json
```

### 3.3 Composition Commands

```bash
scaf compose plan blueprints/app-a.yaml
scaf compose apply blueprints/app-a.yaml --snapshot
scaf compose dry-run blueprints/app-a.yaml
```

### 3.4 Verification Commands

```bash
scaf verify run --profile auth-core-default --asset auth-core
scaf verify inspect ver-001 --json
```

### 3.5 Lineage Commands

```bash
scaf lineage inspect --artifact src/auth/index.ts
scaf lineage graph --run run-001
```

### 3.6 Upgrade Commands

```bash
scaf upgrade plan auth-core --from 1.0.0 --to 1.1.0
scaf upgrade apply auth-core --to 1.1.0 --snapshot
```

### 3.7 Rollback Commands

```bash
scaf rollback plan --operation op-001
scaf rollback apply --snapshot snap-001
```

---

## 4. Exit Codes

| Code | Meaning |
|---:|---|
| 0 | Success |
| 1 | General failure |
| 2 | Schema validation failure |
| 3 | Dependency resolution failure |
| 4 | Provider compatibility failure |
| 5 | Verification failure |
| 6 | Policy denial |
| 7 | Approval required |
| 8 | Snapshot/rollback failure |

---

## 5. Output Shape

```json
{
  "operationId": "op-001",
  "status": "succeeded",
  "summary": "Composition plan generated",
  "artifacts": [],
  "evidence": [],
  "warnings": [],
  "errors": []
}
```
