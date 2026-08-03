# Supabase — schema & migrations

Migrations follow the **layered dependency model** from
[`docs/architecture/DATABASE_MIGRATION_PLAN.md`](../docs/architecture/DATABASE_MIGRATION_PLAN.md).
Every tenant-owned table has `organization_id` + the common audit columns and RLS
policies enforcing organization isolation. Global catalogs (`permissions`,
`metadata_modules`, `countries`, `currencies`, `languages`, `units`) are read-only to
authenticated users.

## Migrations

| File | Layer | Tables |
| --- | --- | --- |
| `0000_extensions.sql` | 0 | pgcrypto, uuid-ossp, pg_trgm |
| `0001_platform_core.sql` | 1 | organizations, organization_settings, profiles (+ RLS helpers, new-user trigger) |
| `0002_rbac.sql` | 2 | permissions*, roles, user_roles, role_permissions (+ permission seed, `seed_default_roles`) |
| `0003_metadata_engine.sql` | 3 | metadata_modules*, custom_field_groups, custom_fields, custom_field_options, custom_field_values |
| `0004_reference_data.sql` | 4 | countries*, currencies*, languages*, units* |
| `0005_crm.sql` | 5 | customers, customer_addresses, customer_contacts |
| `0006_inventory.sql` | 5 | categories, products, product_prices |
| `0007_orders.sql` | 5 | orders, order_items, order_status_history |
| `0008_delivery.sql` | 5 | drivers, vehicles, delivery_assignments |
| `0009_finance.sql` | 5 | invoices, payments, expenses |
| `0010_platform_services.sql` | 6 | audit_logs, notifications, files |

`*` = global (no `organization_id`, read-only catalog).

Migrations are **idempotent** (`create ... if not exists`, `drop policy if exists`), so they
can be re-run safely.

## Applying to the hosted project

Requires a Supabase **personal access token** (`sbp_...`), created at
<https://supabase.com/dashboard/account/tokens>. This is separate from the publishable key
and is never written to disk.

```bash
# runs every migration in order against the project in .env.local, then lists the tables
SUPABASE_ACCESS_TOKEN=sbp_your_token npm run db:migrate
```

The script (`scripts/apply-migrations.mjs`) uses the Supabase Management API, records applied
versions in `supabase_migrations.schema_migrations`, and prints the resulting table list.

Alternatively, once the Supabase CLI is installed and linked, `supabase db push` will apply
the same files.
