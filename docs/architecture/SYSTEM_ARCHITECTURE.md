# System Architecture

> **Version:** 1.0 · **Status:** Living Document
> **Source:** `HDSBiz4 System Architecture.pdf`
> **Related:** [ADR-001](./ADR-001-metadata-driven-multi-tenant.md) · [Database Design](./DATABASE_DESIGN.md) · [Metadata Engine](./METADATA_ENGINE.md) · [RBAC Design](./RBAC_DESIGN.md) · [API Standards](./API_STANDARDS.md)

## 1. Overview

HDSBiz4 is a **metadata-driven, multi-tenant SaaS platform** designed to support home
delivery businesses of different sizes and industries through **configuration instead of
custom development**.

Every organization (tenant) shares the same application while maintaining **complete
logical data isolation**.

## 2. Core Design Principles

### Multi-Tenant First
Designed from day one for multiple organizations. Each tenant has independent users,
customers, products, orders, configuration, and reports. **No tenant can access another
tenant's data.**

### Metadata Driven
Tenant-specific requirements should be solved through metadata whenever practical, rather
than modifying the database schema or application code. Configurable areas include:
Custom Fields, Custom Forms, Validation Rules, Status Lists, Workflows, Dashboards,
Reports, Notifications, Feature Availability.

### Configuration over Customization
The same application code serves every tenant. Differences between organizations are
represented as configuration stored in the database.

### Secure by Default
Security is implemented at every layer: Supabase Authentication, Row Level Security (RLS),
Role-Based Access Control (RBAC), Audit Logging, and server-side authorization.

## 3. Platform Architecture

```
                          HDSBiz4 Platform
                                 │
        ┌────────────────────────┴────────────────────────┐
        │                                                  │
   Platform Core                                    Business Modules
        │                                                  │
 ┌──────┴───────┐                              ┌───────────┴──────────┐
 Authentication   Metadata Engine              CRM            Delivery
 Authorization    Audit Logs                   Inventory      Finance
 Organizations    Settings                     Orders         Reports
 Notifications                                 Customers      Analytics
```

## 4. Platform Core

Shared services used by every business module.

| Service | Responsibility |
| --- | --- |
| **Organizations** | Tenant creation, configuration, subscription, branding, company settings |
| **Authentication** | Supabase Auth: email & password, password reset, session management. Future: OAuth, MFA |
| **Authorization (RBAC)** | Permissions assigned to roles, not users directly. See [RBAC Design](./RBAC_DESIGN.md) |
| **Metadata Engine** | Custom fields, field groups, field types, validation rules, custom views. See [Metadata Engine](./METADATA_ENGINE.md) |
| **Notifications** | Email, SMS, Push, In-App. Future: WhatsApp |
| **Audit Logs** | Every important action logged (login, user created, order updated, payment received, settings changed) |

**RBAC example roles:** Super Admin, Organization Owner, Manager, Dispatcher, Driver,
Accountant, Customer Support.

## 5. Business Modules

| Module | Entities | Future |
| --- | --- | --- |
| **CRM** | Customers, Customer Addresses, Customer Contacts | — |
| **Inventory** | Categories, Products, Pricing, Units | Inventory, Warehouses, Stock Transfers |
| **Orders** | Orders, Order Items, Status History, Returns | — |
| **Delivery** | Drivers, Vehicles, Assignments, Tracking | Route Optimization, GPS Tracking |
| **Finance** | Payments, Invoices, Expenses | Accounting Integration |
| **Reports** | Operational, Financial, Delivery Performance, Customer Analytics | Custom Report Designer |

Each business module should remain **independent**.

## 6. Metadata Engine

Allows tenants to configure application behavior. See [Metadata Engine](./METADATA_ENGINE.md).

- **Initial components:** Metadata Modules, Custom Field Groups, Custom Fields, Field Options, Field Values.
- **Future components:** Form Designer, Workflow Designer, Approval Rules, Dynamic Menus, Dashboard Builder.

## 7. Data Isolation Strategy

Every business record belongs to exactly one organization. Isolation is enforced using:

1. **`organization_id`** on every tenant-owned record
2. **Row Level Security** at the database layer
3. **Application authorization** at the service layer

## 8. Technology Stack

| Layer | Technology |
| --- | --- |
| Frontend | Next.js 16, React 19, TypeScript, Tailwind CSS |
| Backend | Supabase, PostgreSQL |
| Authentication | Supabase Auth |
| Database Management | Supabase CLI |
| ORM | Prisma (optional, for complex server-side data access) |
| State Management | Zustand |
| Data Fetching | TanStack Query |
| Forms | React Hook Form |
| Validation | Zod |

## 9. Folder Structure

```
src/
├── app/
├── components/
├── features/
├── lib/
├── hooks/
├── providers/
├── services/
├── types/
├── utils/
└── middleware.ts
```

Each business module should remain independent.

> ⚠️ **Repo status:** the current repo uses a root-level `app/` (Next.js default), **not**
> `src/app/`, and the `src/` subfolders above do not yet exist. See the
> [reconciliation notes](../README.md#status--reconciliation) in the docs index.

## 10. Development Standards

- Feature-first architecture
- Type-safe development
- Server Components by default; Client Components only when required
- SQL migrations via **Supabase CLI only**
- Git Flow branching strategy
- Code reviews before merging
- Automated formatting and linting
- Comprehensive audit logging

## 11. Future Roadmap (architecture view)

> The canonical, numbered phase plan lives in [Development Roadmap](../development/DEVELOPMENT_ROADMAP.md).
> This is the architecture document's summary view.

1. Authentication, Organizations, RBAC, Metadata Engine
2. Customers, Products, Orders
3. Delivery Management
4. Finance
5. Reporting
6. Workflow Builder
7. Marketplace & Integrations

## 12. Guiding Principle

> If a requirement varies between organizations, evaluate whether it belongs in the
> **Metadata Engine** before implementing it as application logic or database schema.

Stable business entities remain part of the core schema. Configurable behavior belongs in
metadata. This principle guides all future architectural decisions for HDSBiz4.
