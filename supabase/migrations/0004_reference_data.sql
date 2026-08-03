-- Migration 0004 — Layer 4: Shared Reference Data (GLOBAL)
-- countries, currencies, languages, units. Read-only catalogs for all tenants.

create table if not exists public.countries (
  id         uuid primary key default gen_random_uuid(),
  code       text not null unique,   -- ISO 3166-1 alpha-2
  name       text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.currencies (
  id         uuid primary key default gen_random_uuid(),
  code       text not null unique,   -- ISO 4217
  name       text not null,
  symbol     text,
  created_at timestamptz not null default now()
);

create table if not exists public.languages (
  id         uuid primary key default gen_random_uuid(),
  code       text not null unique,   -- ISO 639-1
  name       text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.units (
  id         uuid primary key default gen_random_uuid(),
  code       text not null unique,   -- e.g. pcs, kg, ltr
  name       text not null,
  created_at timestamptz not null default now()
);

-- Global read-only catalogs.
do $$
declare t text;
begin
  foreach t in array array['countries','currencies','languages','units'] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists %I on public.%I', t || '_select', t);
    execute format(
      'create policy %I on public.%I for select to authenticated using (true)',
      t || '_select', t);
  end loop;
end;
$$;

-- Seed a small starter set.
insert into public.currencies (code, name, symbol) values
  ('USD','US Dollar','$'),
  ('EUR','Euro','€'),
  ('GBP','British Pound','£'),
  ('PKR','Pakistani Rupee','₨'),
  ('AED','UAE Dirham','د.إ')
on conflict (code) do nothing;

insert into public.languages (code, name) values
  ('en','English'),
  ('ar','Arabic'),
  ('ur','Urdu')
on conflict (code) do nothing;

insert into public.units (code, name) values
  ('pcs','Pieces'),
  ('kg','Kilogram'),
  ('g','Gram'),
  ('ltr','Litre'),
  ('box','Box'),
  ('dozen','Dozen')
on conflict (code) do nothing;

insert into public.countries (code, name) values
  ('US','United States'),
  ('GB','United Kingdom'),
  ('AE','United Arab Emirates'),
  ('PK','Pakistan'),
  ('SA','Saudi Arabia')
on conflict (code) do nothing;
