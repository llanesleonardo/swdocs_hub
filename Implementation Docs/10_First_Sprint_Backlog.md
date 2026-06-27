# 10 First Sprint Backlog

Document ID: IRP-SCAF-V6-SPRINT-001  
Version: 1.0.0  
Status: Draft Baseline

---

## Sprint Goal

Freeze implementation contracts and build the first executable factory skeleton.

---

## Sprint Duration

Recommended: 2 weeks

---

## Epic 1 - Contract Freeze

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-001 | Review and approve ADRs | ADR-001..012 reviewed and accepted or revised |
| SPRINT1-002 | Freeze starter schemas | `asset.yaml`, `manifest.yaml`, `contract.yaml`, `provider.yaml`, `materializer.yaml`, `verification.yaml`, `telemetry.yaml`, `blueprint.yaml`, `overlay.yaml` accepted |
| SPRINT1-003 | Freeze operation record schema | `operation-record.schema.json` accepted |
| SPRINT1-004 | Freeze kernel API operations | Kernel API operation list accepted |

---

## Epic 2 - Repository Skeleton

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-005 | Create factory repository layout | `/factory-assets`, `/kernel`, `/schemas`, `/generated-apps`, `/ops-db` exist |
| SPRINT1-006 | Add sample `tenant-core` asset | Asset follows standard filesystem |
| SPRINT1-007 | Add sample `auth-core` asset | Asset follows standard filesystem and has at least one provider |
| SPRINT1-008 | Add sample blueprint | Blueprint composes tenant-core and auth-core |

---

## Epic 3 - Kernel Skeleton

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-009 | Implement schema validator | Validates starter YAML schemas |
| SPRINT1-010 | Implement manifest loader | Loads asset manifests from deterministic filesystem |
| SPRINT1-011 | Implement dependency resolver stub | Produces deterministic graph and detects cycles |
| SPRINT1-012 | Implement operation recorder | Writes immutable operation records to PostgreSQL or local JSON fallback |
| SPRINT1-013 | Implement CLI command skeleton | `scaf asset validate`, `scaf blueprint validate`, `scaf compose plan` work |

---

## Epic 4 - Operational DB Bootstrap

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-014 | Apply DB schema | Tables created successfully |
| SPRINT1-015 | Persist execution run | Kernel creates `execution_runs` record |
| SPRINT1-016 | Persist operation record | Kernel creates `operation_records` record |
| SPRINT1-017 | Persist dependency edges | Resolver writes graph edges |

---

## Epic 5 - Verification Bootstrap

| ID | Story | Acceptance Criteria |
|---|---|---|
| SPRINT1-018 | Implement schema-validation gate | Invalid schema blocks operation |
| SPRINT1-019 | Implement dependency-safety gate | Cycle blocks operation |
| SPRINT1-020 | Emit verification evidence record | Gate result stored or written to evidence file |

---

## Definition of Done

A story is done only when:

- it follows the frozen schema,
- it emits or updates an operation record,
- failures are visible,
- tests exist for expected success and failure cases,
- traceability link is updated.

---

## Sprint Exit Criteria

The sprint is successful when:

1. `tenant-core` and `auth-core` assets validate.
2. A blueprint validates.
3. Dependency graph resolves deterministically.
4. Operation records are created.
5. Invalid schema fails clearly.
6. Cycle detection works.
7. CLI can execute the first three commands.
