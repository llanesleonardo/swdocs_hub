# 14 Contract Consistency Fixes Applied
## V6 Implementation Readiness Pack v3

Document ID: IRP-SCAF-V6-FIXES-001  
Version: 1.0.0  
Status: Fixes Applied

---

# 1. Purpose

This document records the fixes applied after the Review and Freeze Assessment.

The previous review found that the architecture was correct but several contract consistency issues needed to be fixed before freeze.

---

# 2. Fix Summary

| Issue | Status | Updated Artifact |
|---|---|---|
| Clarify Asset Catalog | Fixed | `11_Files_vs_DB_Storage_Boundary.md` |
| Add source references to DB-derived records | Fixed | `11_Files_vs_DB_Storage_Boundary.md`, `04a_Operational_Database_Schema_Patch_001.sql` |
| Enforce immutable operation records | Fixed | `04a_Operational_Database_Schema_Patch_001.sql` |
| Separate patch definitions from executions | Fixed | `11_Files_vs_DB_Storage_Boundary.md`, `12_Factory_Assets_Contract_Freeze.md`, `schemas/patch.yaml` |
| Add `template.yaml` | Fixed | `schemas/template.yaml` |
| Add `patch.yaml` | Fixed | `schemas/patch.yaml` |
| Add `secret-resolution` verification gate | Fixed | `06_Verification_Gate_Catalog.md`, `schemas/verification.yaml` |
| Fix verification path mismatches | Fixed | `schemas/verification.yaml` |
| Expand `asset.yaml` artifact references | Fixed | `schemas/asset.yaml` |
| Add patch/template governance schemas | Fixed | `schemas/template.yaml`, `schemas/patch.yaml`, `06_Verification_Gate_Catalog.md` |

---

# 3. Updated Freeze Status

| Area | Freeze Status |
|---|---|
| Files vs DB boundary | Accepted Candidate |
| Factory asset anatomy | Accepted Candidate |
| Asset Catalog model | Accepted Candidate |
| Source-reference rule | Accepted Candidate |
| Operation record immutability | Accepted Candidate |
| Patch governance | Accepted Candidate |
| Template governance | Accepted Candidate |
| Verification gate catalog | Accepted Candidate |
| Starter schemas | Accepted Candidate |
| SQL patch | Accepted Candidate |

---

# 4. Remaining Non-Blocking Work

The following are still recommended, but not required before starting Sprint 1:

1. Complete OpenAPI request/response schemas for every Kernel API operation.
2. Add example full `factory-assets/auth-core/` package.
3. Add contract test fixtures.
4. Add approval record schema.
5. Add policy decision record schema.
6. Add a generated-app sample repository.

---

# 5. Implementation Decision

The pack can now be treated as:

```text
Implementation Baseline Candidate v3
```

Recommended next step:

```text
Review v3 once.
Then mark accepted items as Implementation Baseline v1.
Then start Sprint 1.
```
