-- Migration 0010 — Layer 6: Platform Services
-- audit_logs, notifications, files (tenant-owned).

create table if not exists public.audit_logs (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  actor_id        uuid references public.profiles(id) on delete set null,
  action          text not null,           -- e.g. customers.create, login, logout
  entity_type     text,                    -- e.g. customer
  entity_id       uuid,
  metadata        jsonb,
  ip_address      text,
  created_at      timestamptz not null default now()
);
create index if not exists idx_audit_logs_organization_id on public.audit_logs(organization_id);
create index if not exists idx_audit_logs_actor_id on public.audit_logs(actor_id);
create index if not exists idx_audit_logs_action on public.audit_logs(action);
create index if not exists idx_audit_logs_created_at on public.audit_logs(created_at);

create table if not exists public.notifications (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  recipient_id    uuid references public.profiles(id) on delete cascade,
  channel         text not null default 'in_app' check (channel in ('email','sms','push','in_app')),
  title           text,
  body            text,
  status          text not null default 'pending' check (status in ('pending','sent','failed','read')),
  sent_at         timestamptz,
  read_at         timestamptz,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_notifications_organization_id on public.notifications(organization_id);
create index if not exists idx_notifications_recipient_id on public.notifications(recipient_id);

create table if not exists public.files (
  id              uuid primary key default gen_random_uuid(),
  organization_id uuid not null references public.organizations(id) on delete cascade,
  bucket          text not null,
  path            text not null,
  file_name       text,
  mime_type       text,
  size_bytes      bigint,
  entity_type     text,
  entity_id       uuid,
  created_at      timestamptz not null default now(),
  updated_at      timestamptz not null default now(),
  created_by      uuid references public.profiles(id),
  updated_by      uuid references public.profiles(id)
);
create index if not exists idx_files_organization_id on public.files(organization_id);
create index if not exists idx_files_entity on public.files(entity_type, entity_id);

select public.add_updated_at_trigger('notifications');
select public.add_updated_at_trigger('files');

select public.enable_tenant_rls('audit_logs');
select public.enable_tenant_rls('notifications');
select public.enable_tenant_rls('files');
