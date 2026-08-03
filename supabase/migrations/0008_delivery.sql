-- Migration 0008 — Layer 5: Delivery
-- drivers, vehicles, delivery_assignments (tenant-owned).

create table if not exists public.drivers (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  profile_id      uuid references public.profiles(id) on delete set null,
  first_name      text,
  last_name       text,
  phone           text,
  license_number  text,
  status          text not null default 'active' check (status in ('active','inactive','suspended')),
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_drivers_organization_id on public.drivers(organization_id);
create index if not exists idx_drivers_profile_id on public.drivers(profile_id);

create table if not exists public.vehicles (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  name            text,
  plate_number    text,
  type            text,
  capacity        numeric(14,2),
  status          text not null default 'active' check (status in ('active','inactive','maintenance')),
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_vehicles_organization_id on public.vehicles(organization_id);

create table if not exists public.delivery_assignments (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  order_id        uuid not null references public.orders(id) on delete cascade,
  driver_id       uuid references public.drivers(id) on delete set null,
  vehicle_id      uuid references public.vehicles(id) on delete set null,
  status          text not null default 'assigned',
  assigned_at     timestamptz not null default now(),
  delivered_at    timestamptz,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_delivery_assignments_organization_id on public.delivery_assignments(organization_id);
create index if not exists idx_delivery_assignments_order_id on public.delivery_assignments(order_id);
create index if not exists idx_delivery_assignments_driver_id on public.delivery_assignments(driver_id);
create index if not exists idx_delivery_assignments_vehicle_id on public.delivery_assignments(vehicle_id);

select public.add_updated_at_trigger('drivers');
select public.add_updated_at_trigger('vehicles');
select public.add_updated_at_trigger('delivery_assignments');

select public.enable_tenant_rls('drivers');
select public.enable_tenant_rls('vehicles');
select public.enable_tenant_rls('delivery_assignments');
