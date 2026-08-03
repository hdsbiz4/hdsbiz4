# Database Design

> **Version:** 1.0 · **Status:** Living Document
> **Database:** PostgreSQL (Supabase) · **Architecture:** Metadata-Driven Multi-Tenant SaaS
> **Source:** `HDSBiz4 Database Design.pdf` + `HDSBiz4 Database Design extended.pdf`
> **Related:** [Migration Plan](./DATABASE_MIGRATION_PLAN.md) · [Metadata Engine](./METADATA_ENGINE.md) · [RBAC Design](./RBAC_DESIGN.md)

## 1. Design Principles

- Multi-tenant by design
- Metadata-driven configuration
- Stable schema
- Strong referential integrity
- UUID primary keys
- Row Level Security (RLS)
- Soft delete where appropriate
- Auditability
- Scalability

## 2. Database Layers

```
Platform Core                Business Modules
├── Organizations            ├── CRM
├── Authentication           ├── Inventory
├── RBAC                      ├── Orders
├── Metadata Engine          ├── Delivery
├── Configuration            ├── Finance
├── Audit Logs               └── Reports
└── Notifications
```

## 3. Entity Relationship Diagram (High Level)

```
Organization
├── Profiles
│     └── User Roles
│            └── Roles
│                   └── Role Permissions
│                            └── Permissions
├── Customers
│     └── Customer Addresses
├── Categories
│     └── Products
├── Orders
│     └── Order Items
├── Drivers
├── Vehicles
├── Deliveries
├── Payments
└── Metadata Engine
      ├── Modules
      ├── Field Groups
      ├── Custom Fields
      ├── Field Options
      └── Field Values
```

## 4. Common Table Standards

Every **tenant-owned** table must include:

| Column | Type | Notes |
| --- | --- | --- |
| `id` | UUID | Primary key |
| `organization_id` | UUID | Required unless a global table |
| `created_at` | TIMESTAMPTZ | Creation timestamp |
| `updated_at` | TIMESTAMPTZ | Last update timestamp |
| `created_by` | UUID | Reference to `profiles` |
| `updated_by` | UUID | Reference to `profiles` |

**Optional:** `deleted_at`, `deleted_by`, `is_active`.

## 5. Global vs Tenant-Owned Classification

> ✅ **Adopted design rule** (from `Database Design extended.pdf`). Every table is
> classified as **Global** or **Tenant-Owned** *before* its migration is written. This
> keeps RLS policies consistent and avoids duplicating reference data per tenant.

### Global tables
Shared across the platform, **not** tied to an organization (no `organization_id`, no
tenant RLS):

- `permissions`
- `metadata_modules`
- `countries`
- `currencies`
- `languages`
- `system_settings` *(if needed)*

### Tenant-Owned tables
Always include `organization_id` and are protected by RLS:

- `profiles`
- `roles`
- `customers`
- `products`
- `orders`
- `drivers`
- `vehicles`
- `payments`
- `custom_fields`
- `custom_field_values`
- *(and every other business/transactional table)*

## 6. Platform Core Tables

### `organizations`
Stores tenant information.
**Fields:** `id`, `name`, `slug`, `email`, `phone`, `logo_url`, `timezone`, `currency`, `status`, `created_at`, `updated_at`.

### `profiles`
Extends `auth.users` (Supabase Auth). `id` = `auth.users.id`.
**Fields:** `id`, `organization_id`, `first_name`, `last_name`, `phone`, `avatar_url`, `is_active`.

### `roles`
Tenant-specific role definitions (e.g. Owner, Manager, Dispatcher, Driver, Accountant). See [RBAC Design](./RBAC_DESIGN.md).

### `permissions`
Application permissions in dot notation (e.g. `customers.view`, `customers.create`, `orders.manage`, `products.edit`). **Global table.**

### `user_roles`
Many-to-many between users and roles.

### `role_permissions`
Many-to-many between roles and permissions.

## 7. Metadata Engine Tables

Enables tenant-specific configuration without changing the schema. Full detail in
[Metadata Engine](./METADATA_ENGINE.md).

| Table | Purpose |
| --- | --- |
| `metadata_modules` | Modules that accept custom data (Customers, Orders, Products, Drivers, Vehicles). **Global.** |
| `custom_field_groups` | UI grouping for forms (e.g. "Customer Information", "Vehicle Information") |
| `custom_fields` | Field definitions (see fields below) |
| `custom_field_options` | Dropdown/select values (e.g. Priority: High/Medium/Low) |
| `custom_field_values` | Actual tenant-specific values linked to a record |

**`custom_fields` fields:** `module_id`, `group_id`, `organization_id`, `field_name`,
`label`, `field_type`, `required`, `searchable`, `filterable`, `visible`, `editable`,
`default_value`, `validation_rule`, `sort_order`, `is_active`.

> No database columns need to be added for new tenant-specific fields.

## 8. CRM Module

### `customers`
`id`, `organization_id`, `customer_code`, `first_name`, `last_name`, `email`, `phone`, `status`.

### `customer_addresses`
`customer_id`, `address`, `city`, `area`, `latitude`, `longitude`, `default_address`.

## 9. Inventory

### `categories`
Product categories.

### `products`
`sku`, `barcode`, `name`, `category_id`, `unit`, `price`, `tax`, `image`.

## 10. Orders

### `orders`
`customer_id`, `order_number`, `order_date`, `order_status`, `payment_status`, `delivery_status`, `total_amount`.

### `order_items`
Line items linking an order to products.

### `order_status_history`
Tracks every order status change.

## 11. Delivery

- `drivers` — driver information
- `vehicles` — vehicle information
- `delivery_assignments` — links Order → Driver → Vehicle

## 12. Finance

- `payments` — payment transactions
- `invoices` — invoices
- `expenses` — *(future module)*

## 13. Reporting

Generated from transactional tables. **No reporting tables** unless performance requires
materialized views.

## 14. Audit

### `audit_logs`
Stores: Login, Logout, CRUD operations, Settings changes, Permission changes.

## 15. Notifications

### `notifications`
Stores: Email, SMS, Push, In-App delivery logs.

## 16. Row Level Security

Every tenant-owned table enforces:

- `organization_id` isolation
- Authenticated access
- Role-based authorization

**No tenant can access another tenant's records.**

## 17. UUID Strategy

Every primary key uses UUID. Benefits: global uniqueness, easier synchronization, better
security, distributed scalability. **No integer IDs.**

## 18. Naming Standards

| Element | Convention | Example |
| --- | --- | --- |
| Tables | `snake_case` | `customer_addresses`, `order_items`, `role_permissions` |
| Columns | `snake_case` | `first_name`, `total_amount` |
| Primary key | `id` | `id` |
| Foreign keys | `<referenced_table>_id` | `customer_id`, `organization_id`, `driver_id` |

## 19. Future Expansion

The schema is intentionally designed to support these without major redesign: Warehouse
Management, Inventory Tracking, Purchase Orders, Suppliers, Loyalty Program, Subscription
Billing, Workflow Engine, Report Builder, Dashboard Builder, API Marketplace, Third-Party
Integrations.
