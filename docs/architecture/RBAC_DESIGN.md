# RBAC Design

> **Version:** 1.0 · **Status:** Living Document
> **Source:** `HDSBiz4 - RBAC Design.pdf`
> **Related:** [Database Design](./DATABASE_DESIGN.md) · [API Standards](./API_STANDARDS.md)

## Purpose

Defines authentication and authorization using **Role-Based Access Control (RBAC)**.

## Principles

- Every user belongs to **one** organization.
- A user may have **multiple** roles.
- Roles contain permissions.
- Permissions control application behavior.
- **Authorization is enforced on the server.**

## Core Tables

`profiles` · `roles` · `permissions` · `user_roles` · `role_permissions`.
(See [Database Design §6](./DATABASE_DESIGN.md#6-platform-core-tables).)

## Default Roles

| Scope | Roles |
| --- | --- |
| **Platform** | Super Admin |
| **Organization** | Owner, Administrator, Manager, Dispatcher, Driver, Accountant, Customer Support, Viewer |

## Permission Format

Dot notation: `<resource>.<action>`.

Examples: `customers.view`, `customers.create`, `customers.update`, `customers.delete`,
`orders.assign_driver`, `orders.cancel`, `products.manage`, `reports.view`, `settings.manage`.

## Permission Categories

Authentication · Organizations · Users · Roles · Customers · Products · Orders · Drivers ·
Vehicles · Payments · Reports · Settings · Metadata.

## Authorization Flow

```
User → Authentication → Profile → Roles → Permissions → Resource Access
```

## Multi-Tenant Rules

- Users may only access data within their organization.
- **Super Admin** bypasses tenant restrictions **only** for platform administration.

## Metadata Permissions

`metadata.view` · `metadata.create` · `metadata.update` · `metadata.delete` ·
`metadata.publish`. Only authorized users can modify tenant metadata.

## Future

- Field-level permissions
- Record-level permissions
- Approval-based permissions
- Time-based permissions
- Delegated access
