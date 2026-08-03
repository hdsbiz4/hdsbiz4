-- Migration 0003 — Layer 3: Metadata Engine
-- metadata_modules (global), custom_field_groups, custom_fields,
-- custom_field_options, custom_field_values (tenant-owned).
-- See docs/architecture/METADATA_ENGINE.md.

-- ---------------------------------------------------------------------------
-- metadata_modules (GLOBAL catalog of configurable modules)
-- ---------------------------------------------------------------------------
create table if not exists public.metadata_modules (
  id          uuid primary key default gen_random_uuid(),
  key         text not null unique,   -- e.g. customers
  name        text not null,          -- e.g. Customers
  description text,
  is_active   boolean not null default true,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- custom_field_groups (tenant-owned UI grouping)
-- ---------------------------------------------------------------------------
create table if not exists public.custom_field_groups (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  module_id       uuid not null references public.metadata_modules(id) on delete cascade,
  name            text not null,
  description     text,
  sort_order      integer not null default 0,
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_custom_field_groups_organization_id on public.custom_field_groups(organization_id);
create index if not exists idx_custom_field_groups_module_id on public.custom_field_groups(module_id);

-- ---------------------------------------------------------------------------
-- custom_fields (tenant-owned field definitions)
-- ---------------------------------------------------------------------------
create table if not exists public.custom_fields (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  module_id       uuid not null references public.metadata_modules(id) on delete cascade,
  group_id        uuid references public.custom_field_groups(id) on delete set null,
  field_name      text not null,
  label           text not null,
  field_type      text not null,   -- text, integer, dropdown, date, ... (see METADATA_ENGINE.md)
  required        boolean not null default false,
  searchable      boolean not null default false,
  filterable      boolean not null default false,
  visible         boolean not null default true,
  editable        boolean not null default true,
  default_value   text,
  validation_rule jsonb,
  sort_order      integer not null default 0,
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (organization_id, module_id, field_name)
);
create index if not exists idx_custom_fields_organization_id on public.custom_fields(organization_id);
create index if not exists idx_custom_fields_module_id on public.custom_fields(module_id);
create index if not exists idx_custom_fields_group_id on public.custom_fields(group_id);

-- ---------------------------------------------------------------------------
-- custom_field_options (tenant-owned dropdown/select values)
-- ---------------------------------------------------------------------------
create table if not exists public.custom_field_options (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  field_id        uuid not null references public.custom_fields(id) on delete cascade,
  label           text not null,
  value           text not null,
  sort_order      integer not null default 0,
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_custom_field_options_organization_id on public.custom_field_options(organization_id);
create index if not exists idx_custom_field_options_field_id on public.custom_field_options(field_id);

-- ---------------------------------------------------------------------------
-- custom_field_values (tenant-owned actual data, keyed by record)
-- ---------------------------------------------------------------------------
create table if not exists public.custom_field_values (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  field_id        uuid not null references public.custom_fields(id) on delete cascade,
  record_id       uuid not null,   -- id of the target row (e.g. a customer)
  value           jsonb,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (field_id, record_id)
);
create index if not exists idx_custom_field_values_organization_id on public.custom_field_values(organization_id);
create index if not exists idx_custom_field_values_field_id on public.custom_field_values(field_id);
create index if not exists idx_custom_field_values_record_id on public.custom_field_values(record_id);

-- ---------------------------------------------------------------------------
-- updated_at triggers
-- ---------------------------------------------------------------------------
select public.add_updated_at_trigger('metadata_modules');
select public.add_updated_at_trigger('custom_field_groups');
select public.add_updated_at_trigger('custom_fields');
select public.add_updated_at_trigger('custom_field_options');
select public.add_updated_at_trigger('custom_field_values');

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------

-- metadata_modules: global read-only catalog.
alter table public.metadata_modules enable row level security;
drop policy if exists metadata_modules_select on public.metadata_modules;
create policy metadata_modules_select on public.metadata_modules for select to authenticated
  using (true);

-- tenant-owned tables
select public.enable_tenant_rls('custom_field_groups');
select public.enable_tenant_rls('custom_fields');
select public.enable_tenant_rls('custom_field_options');
select public.enable_tenant_rls('custom_field_values');

-- ---------------------------------------------------------------------------
-- Seed: default metadata modules (global)
-- ---------------------------------------------------------------------------
insert into public.metadata_modules (key, name) values
  ('organizations', 'Organizations'),
  ('customers',     'Customers'),
  ('products',      'Products'),
  ('orders',        'Orders'),
  ('drivers',       'Drivers'),
  ('vehicles',      'Vehicles'),
  ('payments',      'Payments'),
  ('invoices',      'Invoices')
on conflict (key) do nothing;
