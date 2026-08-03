-- Migration 0006 — Layer 5: Inventory
-- categories, products, product_prices (tenant-owned).

create table if not exists public.categories (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  name            text not null,
  parent_id       uuid references public.categories(id) on delete set null,
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_categories_organization_id on public.categories(organization_id);
create index if not exists idx_categories_parent_id on public.categories(parent_id);

create table if not exists public.products (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  category_id     uuid references public.categories(id) on delete set null,
  sku             text,
  barcode         text,
  name            text not null,
  unit            text,
  price           numeric(14,2) not null default 0,
  tax             numeric(6,3) not null default 0,
  image_url       text,
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id),
  unique (organization_id, sku)
);
create index if not exists idx_products_organization_id on public.products(organization_id);
create index if not exists idx_products_category_id on public.products(category_id);
create index if not exists idx_products_barcode on public.products(barcode);
create index if not exists idx_products_name_trgm on public.products using gin (name extensions.gin_trgm_ops);

create table if not exists public.product_prices (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  product_id      uuid not null references public.products(id) on delete cascade,
  name            text,                    -- price list / tier name
  price           numeric(14,2) not null default 0,
  currency        text not null default 'USD',
  is_active       boolean not null default true,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_product_prices_organization_id on public.product_prices(organization_id);
create index if not exists idx_product_prices_product_id on public.product_prices(product_id);

select public.add_updated_at_trigger('categories');
select public.add_updated_at_trigger('products');
select public.add_updated_at_trigger('product_prices');

select public.enable_tenant_rls('categories');
select public.enable_tenant_rls('products');
select public.enable_tenant_rls('product_prices');
