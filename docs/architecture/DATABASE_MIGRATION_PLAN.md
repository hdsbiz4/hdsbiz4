# Database Migration Plan

> **Version:** 1.0 · **Status:** Living Document
> **Database:** PostgreSQL (Supabase) · **Strategy:** Sequential, Version-Controlled
> **Source:** `HDSBiz4 Database Migration Plan.pdf` + `Extension to migration.docx`
> **Related:** [Database Design](./DATABASE_DESIGN.md)

## 1. Migration Philosophy

Every database change must be introduced through a migration. **Production databases must
never be modified manually.** Each migration should be:

- Atomic
- Repeatable
- Version-controlled
- Backward compatible whenever possible

## 2. Migration Naming Standard

```
0001_platform_core.sql
0002_rbac.sql
0003_metadata_engine.sql
0004_crm.sql
...
```

## 3. Layered Dependency Model

> ✅ **Adopted refinement** (from `Extension to migration.docx`). Migrations are organized
> into **dependency layers** rather than by business module. This scales better, reduces
> the risk of circular dependencies, and aligns with the metadata-driven architecture.

| Layer | Contents |
| --- | --- |
| **Layer 0 — Extensions** | PostgreSQL extensions (`pgcrypto`, `uuid-ossp`, `pg_trgm` if needed) |
| **Layer 1 — Platform Core** | `organizations`, `organization_settings`, `profiles` |
| **Layer 2 — Security** | `roles`, `permissions`, `user_roles`, `role_permissions` |
| **Layer 3 — Metadata Engine** | `metadata_modules`, `custom_field_groups`, `custom_fields`, `custom_field_options`, `custom_field_values` |
| **Layer 4 — Shared Reference Data** | `countries`, `currencies`, `languages`, `units`, `tax_rates`, `statuses` (where globally applicable) |
| **Layer 5 — Business Modules** | CRM, Inventory, Orders, Delivery, Finance |
| **Layer 6 — Platform Services** | `audit_logs`, `notifications`, `files` |
| **Layer 7 — Analytics** | views, materialized views, reporting |

## 4. Migration Order (module view)

The original module-numbered plan, mapped onto the layers above:

| Migration | Scope | Tables |
| --- | --- | --- |
| `0001` | Platform Core | `organizations`, `organization_settings`, `profiles` |
| `0002` | RBAC | `roles`, `permissions`, `user_roles`, `role_permissions` + seed default roles/permissions |
| `0003` | Metadata Engine | `metadata_modules`, `custom_field_groups`, `custom_fields`, `custom_field_options`, `custom_field_values` |
| `0004` | CRM | `customers`, `customer_addresses`, `customer_contacts` (indexes: `customer_code`, `phone`, `email`) |
| `0005` | Inventory | `categories`, `products`, `product_prices` |
| `0006` | Orders | `orders`, `order_items`, `order_status_history` (indexes: `order_number`, `customer_id`, `status`) |
| `0007` | Delivery | `drivers`, `vehicles`, `delivery_assignments` |
| `0008` | Finance | `payments`, `invoices`, `expenses` |
| `0009` | Platform Services | `notifications`, `audit_logs`, `files` |
| `0010` | Reporting | views, materialized views, analytics |

## 5. Common Columns

Every tenant-owned table: `id UUID PRIMARY KEY`, `organization_id UUID`, `created_at
TIMESTAMPTZ`, `updated_at TIMESTAMPTZ`, `created_by UUID`, `updated_by UUID`.
**Optional:** `deleted_at`, `deleted_by`, `is_active`.

## 6. UUID Strategy

Every primary key uses UUID; every foreign key references UUID. **No integer IDs.**

## 7. Index Standards

Create indexes for foreign keys, search fields, frequently filtered columns, and
frequently sorted columns — e.g. `organization_id`, `customer_id`, `driver_id`, `status`,
`created_at`.

## 8. Foreign Key Rules

Every FK must reference a UUID, use explicit naming, and define `ON DELETE` behavior.
Example: `orders.customer_id → customers.id`.

## 9. Row Level Security

Every tenant-owned table must, **in the same migration as the table**:

- Enable RLS
- Define `SELECT`, `INSERT`, `UPDATE`, and `DELETE` policies

## 10. Seed Data

Seed **only platform data** — Permissions, Metadata Modules, Countries, Currencies,
Languages. **Do not seed tenant business data.**

## 11. Rollback Strategy

Every migration should have a rollback script for development environments. Production
rollbacks require careful review and may instead use corrective forward migrations.

## 12. Data Integrity Rules

Use `NOT NULL` where appropriate, `CHECK` constraints, and `UNIQUE` constraints. Avoid
duplicate business data. Enforce referential integrity.

## 13. Naming Standards

| Element | Convention |
| --- | --- |
| Tables / Columns | `snake_case` |
| Indexes | `idx_<table>_<column>` |
| Foreign keys | `fk_<table>_<referenced_table>` |
| Unique constraints | `uq_<table>_<column>` |

## 14. Migration Checklist

Before applying a migration: tables created · primary keys defined · foreign keys defined ·
indexes added · constraints validated · RLS enabled · policies created · seed data reviewed ·
tested locally · committed to Git.

## 15. Development Workflow

```
Requirement → Architecture Review → Database Design → Migration Script
→ Local Testing → Code Review → Git Commit → Deploy Migration
```

The migration history should remain **linear, well-documented, and reproducible** for every
environment.
