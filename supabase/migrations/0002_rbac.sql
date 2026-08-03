-- Migration 0002 — Layer 2: Security (RBAC)
-- roles, permissions (global), user_roles, role_permissions.
-- See docs/architecture/RBAC_DESIGN.md.

-- ---------------------------------------------------------------------------
-- permissions (GLOBAL catalog)
-- ---------------------------------------------------------------------------
create table if not exists public.permissions (
  id          uuid primary key default gen_random_uuid(),
  action      text not null unique,          -- e.g. customers.view
  category    text not null,                 -- e.g. Customers
  description text,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);

-- ---------------------------------------------------------------------------
-- roles (tenant-owned)
-- ---------------------------------------------------------------------------
create table if not exists public.roles (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  name            text not null,
  description     text,
  is_system       boolean not null default false,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (organization_id, name)
);
create index if not exists idx_roles_organization_id on public.roles(organization_id);

-- ---------------------------------------------------------------------------
-- user_roles (tenant-owned M:N profiles<->roles)
-- ---------------------------------------------------------------------------
create table if not exists public.user_roles (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  user_id         uuid not null references public.profiles(id) on delete cascade,
  role_id         uuid not null references public.roles(id) on delete cascade,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (user_id, role_id)
);
create index if not exists idx_user_roles_organization_id on public.user_roles(organization_id);
create index if not exists idx_user_roles_user_id on public.user_roles(user_id);
create index if not exists idx_user_roles_role_id on public.user_roles(role_id);

-- ---------------------------------------------------------------------------
-- role_permissions (tenant-owned M:N roles<->permissions)
-- ---------------------------------------------------------------------------
create table if not exists public.role_permissions (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  role_id         uuid not null references public.roles(id) on delete cascade,
  permission_id   uuid not null references public.permissions(id) on delete cascade,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (role_id, permission_id)
);
create index if not exists idx_role_permissions_organization_id on public.role_permissions(organization_id);
create index if not exists idx_role_permissions_role_id on public.role_permissions(role_id);
create index if not exists idx_role_permissions_permission_id on public.role_permissions(permission_id);

-- ---------------------------------------------------------------------------
-- updated_at triggers
-- ---------------------------------------------------------------------------
select public.add_updated_at_trigger('permissions');
select public.add_updated_at_trigger('roles');
select public.add_updated_at_trigger('user_roles');
select public.add_updated_at_trigger('role_permissions');

-- ---------------------------------------------------------------------------
-- Row Level Security
-- ---------------------------------------------------------------------------

-- permissions: global read-only catalog for authenticated users.
alter table public.permissions enable row level security;
drop policy if exists permissions_select on public.permissions;
create policy permissions_select on public.permissions for select to authenticated
  using (true);

-- tenant-owned tables
select public.enable_tenant_rls('roles');
select public.enable_tenant_rls('user_roles');
select public.enable_tenant_rls('role_permissions');

-- ---------------------------------------------------------------------------
-- Seed: permission catalog (global platform data)
-- ---------------------------------------------------------------------------
insert into public.permissions (action, category, description) values
  ('organizations.view',    'Organizations', 'View organization'),
  ('organizations.manage',  'Organizations', 'Manage organization settings'),
  ('users.view',            'Users',         'View users'),
  ('users.invite',          'Users',         'Invite users'),
  ('users.manage',          'Users',         'Manage users'),
  ('roles.view',            'Roles',         'View roles'),
  ('roles.manage',          'Roles',         'Manage roles and permissions'),
  ('customers.view',        'Customers',     'View customers'),
  ('customers.create',      'Customers',     'Create customers'),
  ('customers.update',      'Customers',     'Update customers'),
  ('customers.delete',      'Customers',     'Delete customers'),
  ('products.view',         'Products',      'View products'),
  ('products.manage',       'Products',      'Manage products'),
  ('orders.view',           'Orders',        'View orders'),
  ('orders.create',         'Orders',        'Create orders'),
  ('orders.update',         'Orders',        'Update orders'),
  ('orders.cancel',         'Orders',        'Cancel orders'),
  ('orders.assign_driver',  'Orders',        'Assign a driver to an order'),
  ('drivers.view',          'Drivers',       'View drivers'),
  ('drivers.manage',        'Drivers',       'Manage drivers'),
  ('vehicles.view',         'Vehicles',      'View vehicles'),
  ('vehicles.manage',       'Vehicles',      'Manage vehicles'),
  ('payments.view',         'Payments',      'View payments'),
  ('payments.manage',       'Payments',      'Manage payments'),
  ('reports.view',          'Reports',       'View reports'),
  ('settings.manage',       'Settings',      'Manage settings'),
  ('metadata.view',         'Metadata',      'View metadata configuration'),
  ('metadata.create',       'Metadata',      'Create metadata configuration'),
  ('metadata.update',       'Metadata',      'Update metadata configuration'),
  ('metadata.delete',       'Metadata',      'Delete metadata configuration'),
  ('metadata.publish',      'Metadata',      'Publish metadata configuration')
on conflict (action) do nothing;

-- ---------------------------------------------------------------------------
-- Helper: seed the default role set for an organization (call during onboarding).
-- ---------------------------------------------------------------------------
create or replace function public.seed_default_roles(p_org_id uuid)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  r text;
  default_roles text[] := array[
    'Owner','Administrator','Manager','Dispatcher',
    'Driver','Accountant','Customer Support','Viewer'
  ];
begin
  foreach r in array default_roles loop
    insert into public.roles (organization_id, name, is_system)
    values (p_org_id, r, true)
    on conflict (organization_id, name) do nothing;
  end loop;
end;
$$;
