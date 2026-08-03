-- Migration 0001 — Layer 1: Platform Core
-- organizations, organization_settings, profiles + shared RLS/utility helpers.
-- See docs/architecture/DATABASE_DESIGN.md and DATABASE_MIGRATION_PLAN.md.

-- ---------------------------------------------------------------------------
-- Shared utility helpers
-- ---------------------------------------------------------------------------

-- Auto-maintain updated_at on UPDATE.
create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

-- Attach the updated_at trigger to a table (idempotent).
create or replace function public.add_updated_at_trigger(p_table text)
returns void
language plpgsql
as $$
begin
  execute format('drop trigger if exists trg_set_updated_at on public.%I', p_table);
  execute format(
    'create trigger trg_set_updated_at before update on public.%I
       for each row execute function public.set_updated_at()', p_table);
end;
$$;

-- Enable RLS on a tenant-owned table and create the four standard
-- organization-isolation policies (idempotent). The table must have an
-- `organization_id uuid` column.
create or replace function public.enable_tenant_rls(p_table text)
returns void
language plpgsql
as $$
begin
  execute format('alter table public.%I enable row level security', p_table);

  execute format('drop policy if exists tenant_select on public.%I', p_table);
  execute format(
    'create policy tenant_select on public.%I for select to authenticated
       using (organization_id = public.current_org_id())', p_table);

  execute format('drop policy if exists tenant_insert on public.%I', p_table);
  execute format(
    'create policy tenant_insert on public.%I for insert to authenticated
       with check (organization_id = public.current_org_id())', p_table);

  execute format('drop policy if exists tenant_update on public.%I', p_table);
  execute format(
    'create policy tenant_update on public.%I for update to authenticated
       using (organization_id = public.current_org_id())
       with check (organization_id = public.current_org_id())', p_table);

  execute format('drop policy if exists tenant_delete on public.%I', p_table);
  execute format(
    'create policy tenant_delete on public.%I for delete to authenticated
       using (organization_id = public.current_org_id())', p_table);
end;
$$;

-- ---------------------------------------------------------------------------
-- organizations (tenant root)
-- ---------------------------------------------------------------------------
create table if not exists public.organizations (
  id          uuid primary key default gen_random_uuid(),
  name        text not null,
  slug        text not null unique,
  email       text,
  phone       text,
  logo_url    text,
  timezone    text not null default 'UTC',
  currency    text not null default 'USD',
  status      text not null default 'active' check (status in ('active', 'suspended', 'inactive')),
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now(),
  created_by  uuid,
  updated_by  uuid
);

-- ---------------------------------------------------------------------------
-- profiles (extends auth.users)
-- organization_id is nullable so a user can exist before joining/creating an org.
-- ---------------------------------------------------------------------------
create table if not exists public.profiles (
  id              uuid primary key references auth.users(id) on delete cascade,
  organization_id uuid references public.organizations(id) on delete set null,
  first_name      text,
  last_name       text,
  phone           text,
  avatar_url      text,
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid,
  updated_by      uuid
);
create index if not exists idx_profiles_organization_id on public.profiles(organization_id);

-- ---------------------------------------------------------------------------
-- organization_settings (1 row per org, key/value config)
-- ---------------------------------------------------------------------------
create table if not exists public.organization_settings (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  key             text not null,
  value           jsonb not null default '{}'::jsonb,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid,
  updated_by      uuid,
  unique (organization_id, key)
);
create index if not exists idx_organization_settings_organization_id on public.organization_settings(organization_id);

-- ---------------------------------------------------------------------------
-- current_org_id(): the org of the authenticated user.
-- SECURITY DEFINER so it bypasses RLS on profiles (avoids recursion).
-- ---------------------------------------------------------------------------
create or replace function public.current_org_id()
returns uuid
language sql
stable
security definer
set search_path = public
as $$
  select organization_id from public.profiles where id = auth.uid();
$$;

-- ---------------------------------------------------------------------------
-- Auto-create a profile row when a new auth user signs up.
-- ---------------------------------------------------------------------------
create or replace function public.handle_new_user()
returns trigger
language plpgsql
security definer
set search_path = public
as $$
begin
  insert into public.profiles (id, first_name, last_name)
  values (
    new.id,
    new.raw_user_meta_data ->> 'first_name',
    new.raw_user_meta_data ->> 'last_name'
  )
  on conflict (id) do nothing;
  return new;
end;
$$;

drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- ---------------------------------------------------------------------------
-- updated_at triggers
-- ---------------------------------------------------------------------------
select public.add_updated_at_trigger('organizations');
select public.add_updated_at_trigger('profiles');
select public.add_updated_at_trigger('organization_settings');

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------

-- organizations: members see their own org; any authenticated user can create one (onboarding).
alter table public.organizations enable row level security;
drop policy if exists organizations_select on public.organizations;
create policy organizations_select on public.organizations for select to authenticated
  using (id = public.current_org_id());
drop policy if exists organizations_insert on public.organizations;
create policy organizations_insert on public.organizations for insert to authenticated
  with check (true);
drop policy if exists organizations_update on public.organizations;
create policy organizations_update on public.organizations for update to authenticated
  using (id = public.current_org_id()) with check (id = public.current_org_id());
drop policy if exists organizations_delete on public.organizations;
create policy organizations_delete on public.organizations for delete to authenticated
  using (id = public.current_org_id());

-- profiles: users see themselves and same-org members; users edit only themselves.
alter table public.profiles enable row level security;
drop policy if exists profiles_select on public.profiles;
create policy profiles_select on public.profiles for select to authenticated
  using (id = auth.uid() or organization_id = public.current_org_id());
drop policy if exists profiles_insert on public.profiles;
create policy profiles_insert on public.profiles for insert to authenticated
  with check (id = auth.uid());
drop policy if exists profiles_update on public.profiles;
create policy profiles_update on public.profiles for update to authenticated
  using (id = auth.uid()) with check (id = auth.uid());

-- organization_settings: standard tenant isolation.
select public.enable_tenant_rls('organization_settings');
