-- Migration 0005 — Layer 5: CRM
-- customers, customer_addresses, customer_contacts (tenant-owned).

create table if not exists public.customers (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  customer_code   text,
  first_name      text,
  last_name       text,
  email           text,
  phone           text,
  status          text not null default 'active' check (status in ('active','inactive','blocked')),
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (organization_id, customer_code)
);
create index if not exists idx_customers_organization_id on public.customers(organization_id);
create index if not exists idx_customers_email on public.customers(email);
create index if not exists idx_customers_phone on public.customers(phone);
create index if not exists idx_customers_name_trgm on public.customers using gin ((coalesce(first_name,'') || ' ' || coalesce(last_name,'')) extensions.gin_trgm_ops);

create table if not exists public.customer_addresses (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  customer_id     uuid not null references public.customers(id) on delete cascade,
  address         text,
  city            text,
  area            text,
  latitude        numeric(10,7),
  longitude       numeric(10,7),
  default_address boolean not null default false,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_customer_addresses_organization_id on public.customer_addresses(organization_id);
create index if not exists idx_customer_addresses_customer_id on public.customer_addresses(customer_id);

create table if not exists public.customer_contacts (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  customer_id     uuid not null references public.customers(id) on delete cascade,
  name            text,
  email           text,
  phone           text,
  role            text,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_customer_contacts_organization_id on public.customer_contacts(organization_id);
create index if not exists idx_customer_contacts_customer_id on public.customer_contacts(customer_id);

select public.add_updated_at_trigger('customers');
select public.add_updated_at_trigger('customer_addresses');
select public.add_updated_at_trigger('customer_contacts');

select public.enable_tenant_rls('customers');
select public.enable_tenant_rls('customer_addresses');
select public.enable_tenant_rls('customer_contacts');
