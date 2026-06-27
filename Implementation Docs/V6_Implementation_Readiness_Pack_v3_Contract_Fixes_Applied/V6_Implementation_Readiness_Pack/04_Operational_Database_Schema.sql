-- V6 Implementation Readiness Pack
-- Operational Database Schema
-- PostgreSQL

create table if not exists execution_runs (
    run_id text primary key,
    created_at timestamptz not null default now(),
    completed_at timestamptz,
    status text not null check (status in ('planned','running','succeeded','failed','blocked','rolled_back')),
    blueprint_id text,
    blueprint_version text,
    actor_id text not null,
    actor_type text not null check (actor_type in ('human','agent','system')),
    surface text not null check (surface in ('cli','web','mcp','system')),
    environment text,
    summary text
);

create table if not exists operation_records (
    operation_id text primary key,
    run_id text not null references execution_runs(run_id),
    created_at timestamptz not null default now(),
    operation_type text not null,
    mode text not null check (mode in ('plan','dry-run','apply')),
    status text not null check (status in ('planned','running','succeeded','failed','blocked')),
    actor_id text not null,
    actor_type text not null,
    surface text not null,
    input_hash text,
    output_hash text,
    request_payload jsonb not null,
    response_payload jsonb,
    object_uri text,
    immutable boolean not null default true
);

create table if not exists asset_versions (
    asset_id text not null,
    asset_version text not null,
    status text not null check (status in ('experimental','candidate','verified','promoted','deprecated')),
    category text,
    git_ref text,
    manifest_path text,
    created_at timestamptz not null default now(),
    primary key (asset_id, asset_version)
);

create table if not exists dependency_edges (
    edge_id bigserial primary key,
    run_id text references execution_runs(run_id),
    source_asset_id text not null,
    source_asset_version text not null,
    target_asset_id text not null,
    target_asset_version_constraint text not null,
    resolved_target_version text,
    required boolean not null default true
);

create table if not exists provider_bindings (
    binding_id bigserial primary key,
    run_id text not null references execution_runs(run_id),
    asset_id text not null,
    asset_version text not null,
    provider_id text not null,
    provider_version text not null,
    contract_id text not null,
    contract_version text not null,
    compatibility_status text not null check (compatibility_status in ('compatible','incompatible','unknown'))
);

create table if not exists verification_results (
    verification_id text primary key,
    run_id text not null references execution_runs(run_id),
    operation_id text references operation_records(operation_id),
    profile_id text not null,
    gate_id text not null,
    priority text not null check (priority in ('critical','high','medium','low','optional')),
    blocking boolean not null,
    status text not null check (status in ('passed','failed','skipped','warning')),
    evidence_uri text,
    input_hash text,
    output_hash text,
    created_at timestamptz not null default now()
);

create table if not exists artifact_lineage (
    artifact_id text primary key,
    run_id text not null references execution_runs(run_id),
    operation_id text references operation_records(operation_id),
    asset_id text,
    asset_version text,
    provider_id text,
    materializer_id text,
    artifact_type text not null,
    artifact_path text not null,
    object_uri text,
    input_hash text,
    output_hash text,
    created_at timestamptz not null default now()
);

create table if not exists snapshots (
    snapshot_id text primary key,
    run_id text not null references execution_runs(run_id),
    operation_id text references operation_records(operation_id),
    snapshot_type text not null check (snapshot_type in ('pre-mutation','post-mutation','manual')),
    object_uri text not null,
    state_hash text not null,
    created_at timestamptz not null default now()
);

create table if not exists promotion_records (
    promotion_id text primary key,
    run_id text not null references execution_runs(run_id),
    asset_id text,
    product_id text,
    promoted_version text not null,
    verification_id text references verification_results(verification_id),
    approved_by text,
    approval_record_uri text,
    status text not null check (status in ('approved','rejected','promoted','failed')),
    created_at timestamptz not null default now()
);

create table if not exists rollback_records (
    rollback_id text primary key,
    run_id text not null references execution_runs(run_id),
    failed_operation_id text references operation_records(operation_id),
    target_snapshot_id text not null references snapshots(snapshot_id),
    status text not null check (status in ('started','succeeded','failed')),
    verification_id text references verification_results(verification_id),
    created_at timestamptz not null default now()
);

create table if not exists telemetry_events (
    event_id text primary key,
    run_id text references execution_runs(run_id),
    operation_id text references operation_records(operation_id),
    trace_id text,
    event_name text not null,
    event_category text not null,
    actor_id text,
    actor_type text,
    asset_id text,
    asset_version text,
    environment text,
    payload jsonb not null,
    created_at timestamptz not null default now()
);

create index if not exists idx_operation_records_run_id on operation_records(run_id);
create index if not exists idx_dependency_edges_source on dependency_edges(source_asset_id, source_asset_version);
create index if not exists idx_dependency_edges_target on dependency_edges(target_asset_id);
create index if not exists idx_verification_results_run on verification_results(run_id);
create index if not exists idx_artifact_lineage_run on artifact_lineage(run_id);
create index if not exists idx_telemetry_events_trace on telemetry_events(trace_id);
