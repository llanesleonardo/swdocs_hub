# 04 Operational Database Schema

Document ID: IRP-SCAF-V6-DB  
Version: 1.0.0  
Status: Draft Baseline

---

## 1. Purpose

The Operational DB stores metadata needed for:

- execution runs
- immutable operation records
- dependency edges
- provider bindings
- verification evidence
- upgrade lineage
- artifact lineage
- snapshots
- promotion history
- rollback history

PostgreSQL is the initial database.

---

## 2. Design Rules

| Rule | Meaning |
|---|---|
| DB stores metadata | Large artifacts and evidence files go to object storage |
| Operation records are append-only | Never update completed operation records |
| Lineage is queryable | Assets, providers, artifacts, and runs must connect |
| Verification evidence is durable | Evidence references object storage |
| Rollback references snapshots | Rollback is never anonymous |

---

## 3. Tables

See `04_Operational_Database_Schema.sql`.

---

## 4. Minimum Query Use Cases

| Use Case | Tables |
|---|---|
| Show run history | `operation_records`, `execution_runs` |
| Explain generated file | `artifact_lineage`, `operation_records` |
| Find impacted apps from asset upgrade | `dependency_edges`, `artifact_lineage` |
| Verify promotion eligibility | `verification_results`, `promotion_records` |
| Roll back failed generation | `snapshots`, `rollback_records`, `operation_records` |
