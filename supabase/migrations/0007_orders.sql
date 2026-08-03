-- Migration 0007 — Layer 5: Orders
-- orders, order_items, order_status_history (tenant-owned).

create table if not exists public.orders (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  customer_id     uuid references public.customers(id) on delete set null,
  order_number    text,
  order_date      timestamptz not null default now(),
  order_status    text not null default 'pending',
  payment_status  text not null default 'unpaid',
  delivery_status text not null default 'pending',
  total_amount    numeric(14,2) not null default 0,
  notes           text,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (organization_id, order_number)
);
create index if not exists idx_orders_organization_id on public.orders(organization_id);
create index if not exists idx_orders_customer_id on public.orders(customer_id);
create index if not exists idx_orders_order_status on public.orders(order_status);
create index if not exists idx_orders_created_at on public.orders(created_at);

create table if not exists public.order_items (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  order_id        uuid not null references public.orders(id) on delete cascade,
  product_id      uuid references public.products(id) on delete set null,
  description     text,
  quantity        numeric(14,3) not null default 1,
  unit_price      numeric(14,2) not null default 0,
  tax             numeric(6,3) not null default 0,
  line_total      numeric(14,2) not null default 0,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_order_items_organization_id on public.order_items(organization_id);
create index if not exists idx_order_items_order_id on public.order_items(order_id);
create index if not exists idx_order_items_product_id on public.order_items(product_id);

create table if not exists public.order_status_history (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  order_id        uuid not null references public.orders(id) on delete cascade,
  status_type     text not null default 'order',  -- order | payment | delivery
  from_status     text,
  to_status       text not null,
  note            text,
  created_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id)
);
create index if not exists idx_order_status_history_organization_id on public.order_status_history(organization_id);
create index if not exists idx_order_status_history_order_id on public.order_status_history(order_id);

select public.add_updated_at_trigger('orders');
select public.add_updated_at_trigger('order_items');

select public.enable_tenant_rls('orders');
select public.enable_tenant_rls('order_items');
select public.enable_tenant_rls('order_status_history');
