-- Migration 0009 — Layer 5: Finance
-- payments, invoices, expenses (tenant-owned).

create table if not exists public.invoices (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  customer_id     uuid references public.customers(id) on delete set null,
  order_id        uuid references public.orders(id) on delete set null,
  invoice_number  text,
  status          text not null default 'draft',
  issue_date      date not null default current_date,
  due_date        date,
  total_amount    numeric(14,2) not null default 0,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (organization_id, invoice_number)
);
create index if not exists idx_invoices_organization_id on public.invoices(organization_id);
create index if not exists idx_invoices_customer_id on public.invoices(customer_id);
create index if not exists idx_invoices_order_id on public.invoices(order_id);

create table if not exists public.payments (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  customer_id     uuid references public.customers(id) on delete set null,
  order_id        uuid references public.orders(id) on delete set null,
  invoice_id      uuid references public.invoices(id) on delete set null,
  amount          numeric(14,2) not null default 0,
  currency        text not null default 'USD',
  method          text,
  status          text not null default 'completed',
  reference       text,
  idempotency_key text,
  paid_at         timestamptz not null default now(),
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (organization_id, idempotency_key)
);
create index if not exists idx_payments_organization_id on public.payments(organization_id);
create index if not exists idx_payments_customer_id on public.payments(customer_id);
create index if not exists idx_payments_order_id on public.payments(order_id);
create index if not exists idx_payments_invoice_id on public.payments(invoice_id);

create table if not exists public.expenses (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  category        text,
  description     text,
  amount          numeric(14,2) not null default 0,
  currency        text not null default 'USD',
  spent_at        date not null default current_date,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_expenses_organization_id on public.expenses(organization_id);

select public.add_updated_at_trigger('invoices');
select public.add_updated_at_trigger('payments');
select public.add_updated_at_trigger('expenses');

select public.enable_tenant_rls('invoices');
select public.enable_tenant_rls('payments');
select public.enable_tenant_rls('expenses');
