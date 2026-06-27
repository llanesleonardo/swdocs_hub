-- V6 Implementation Readiness Pack
-- SQL Patch 001: Source References, Immutability, Patch/Template Governance
-- Applies after 04_Operational_Database_Schema.sql

-- 1. Add source-reference fields to asset-derived tables.

alter table asset_versions
  add column if not exists git_repo text,
  add column if not exists git_ref text,
  add column if not exists file_path text,
  add column if not exists content_hash text,
  add column if not exists schema_version text;

alter table provider_bindings
  add column if not exists git_repo text,
  add column if not exists git_ref text,
  add column if not exists file_path text,
  add column if not exists content_hash text,
  add column if not exists schema_version text;

alter table verification_results
  add column if not exists git_repo text,
  add column if not exists git_ref text,
  add column if not exists file_path text,
  add column if not exists content_hash text,
  add column if not exists schema_version text;

alter table artifact_lineage
  add column if not exists git_repo text,
  add column if not exists git_ref text,
  add column if not exists file_path text,
  add column if not exists content_hash text,
  add column if not exists schema_version text;

alter table dependency_edges
  add column if not exists git_repo text,
  add column if not exists git_ref text,
  add column if not exists file_path text,
  add column if not exists content_hash text,
  add column if not exists schema_version text;

-- 2. Execution log metadata table.
-- Large logs belong in object storage. This table stores searchable metadata only.

create table if not exists execution_logs (
    log_id text primary key,
    run_id text not null references execution_runs(run_id),
    operation_id text references operation_records(operation_id),
    log_level text not null check (log_level in ('debug','info','warn','error','fatal')),
    message_summary text,
    object_uri text,
    content_hash text,
    retention_class text,
    created_at timestamptz not null default now()
);

-- 3. Patch execution records.
-- Patch definitions are files. Patch executions are DB records.

create table if not exists patch_execution_records (
    patch_execution_id text primary key,
    run_id text not null references execution_runs(run_id),
    operation_id text references operation_records(operation_id),
    patch_id text not null,
    asset_id text not null,
    asset_version text not null,
    git_repo text,
    git_ref text,
    file_path text,
    content_hash text not null,
    schema_version text not null,
    status text not null check (status in ('planned','applied','failed','reverted')),
    diff_uri text,
    evidence_uri text,
    created_at timestamptz not null default now()
);

-- 4. Template usage records.
-- Template definitions are files. Template usage is operational metadata.

create table if not exists template_usage_records (
    template_usage_id text primary key,
    run_id text not null references execution_runs(run_id),
    operation_id text references operation_records(operation_id),
    template_id text not null,
    asset_id text not null,
    asset_version text not null,
    provider_id text,
    runtime text,
    generated_path text,
    git_repo text,
    git_ref text,
    file_path text,
    content_hash text not null,
    schema_version text not null,
    output_hash text,
    created_at timestamptz not null default now()
);

-- 5. Append-only protection for completed operation records.
-- This prevents UPDATE/DELETE after operation reaches terminal status.

create or replace function prevent_completed_operation_record_mutation()
returns trigger as $$
begin
    if old.status in ('succeeded', 'failed', 'blocked') then
        raise exception 'Completed operation_records are immutable. Insert a correction record instead. operation_id=%', old.operation_id;
    end if;
    return new;
end;
$$ language plpgsql;

drop trigger if exists trg_prevent_completed_operation_record_update on operation_records;

create trigger trg_prevent_completed_operation_record_update
before update on operation_records
for each row
execute function prevent_completed_operation_record_mutation();

create or replace function prevent_operation_record_delete()
returns trigger as $$
begin
    raise exception 'operation_records are append-only and cannot be deleted. operation_id=%', old.operation_id;
end;
$$ language plpgsql;

drop trigger if exists trg_prevent_operation_record_delete on operation_records;

create trigger trg_prevent_operation_record_delete
before delete on operation_records
for each row
execute function prevent_operation_record_delete();

-- 6. Helpful indexes.

create index if not exists idx_patch_execution_records_run on patch_execution_records(run_id);
create index if not exists idx_patch_execution_records_patch on patch_execution_records(patch_id);
create index if not exists idx_template_usage_records_run on template_usage_records(run_id);
create index if not exists idx_template_usage_records_template on template_usage_records(template_id);
create index if not exists idx_execution_logs_run on execution_logs(run_id);
