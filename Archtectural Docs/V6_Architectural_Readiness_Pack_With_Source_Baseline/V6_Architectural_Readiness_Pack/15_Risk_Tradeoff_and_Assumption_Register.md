# 15 Risk, Tradeoff, and Assumption Register

Document ID: ARP-SCAF-V6-RISK  
Version: 1.0.0  
Status: Architecture Baseline Candidate

## Architecture Risks

| Risk ID | Risk | Severity | Mitigation |
|---|---|---:|---|
| RISK-001 | Kernel becomes too large | High | Modular internal boundaries |
| RISK-002 | DB becomes canonical factory | High | Files vs DB boundary |
| RISK-003 | Materializers become uncontrolled generators | High | Determinism + verification |
| RISK-004 | Asset schemas drift | High | Freeze implementation contracts |
| RISK-005 | Verification becomes too complex | Medium | Risk-proportional gates |
| RISK-006 | AI bypasses governance | High | Kernel-bounded AI |
| RISK-007 | Rollback cannot be trusted | High | Snapshots + operation lineage |
| RISK-008 | Runtime scope explodes MVP | High | Separate Runtime Operations Platform |
| RISK-009 | Asset catalog becomes new source of truth | Medium | Catalog as logical view only |
| RISK-010 | Template/patch entropy | Medium | Template and patch governance |

## Architecture Tradeoffs

| Decision | Benefit | Cost |
|---|---|---|
| Modular monolith first | Simpler implementation and debugging | Later service extraction may be needed |
| Git/file asset source | Reviewability and reproducibility | Requires indexing for queryability |
| Postgres operational graph | Simple stack | Complex graph queries may eventually need graph DB |
| Bounded verification | Prevents paralysis | May miss advanced runtime issues early |
| Kernel-owned mutation | Strong governance | Kernel design becomes critical |
| Runtime deferral | Keeps MVP focused | Runtime maturity comes later |

## Assumptions

| ID | Assumption | Validation |
|---|---|---|
| ASM-001 | Postgres is sufficient for MVP graph queries | Validate with dependency traversal tests |
| ASM-002 | Factory assets can be represented as files | Validate with `tenant-core` and `auth-core` |
| ASM-003 | Deterministic materializers are practical | Validate output hash reproducibility |
| ASM-004 | Runtime operations can be deferred | Validate MVP does not require deployment automation |
| ASM-005 | Providers can implement stable contracts | Validate provider swap demo |
| ASM-006 | Asset catalog can be read-model only | Validate catalog query scenarios |
