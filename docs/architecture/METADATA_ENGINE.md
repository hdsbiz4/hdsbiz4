# Metadata Engine

> **Version:** 1.0 · **Status:** Living Document
> **Source:** `HDSBiz4 Metadata Engine.pdf`
> **Related:** [Database Design](./DATABASE_DESIGN.md) · [API Standards](./API_STANDARDS.md) · [RBAC Design](./RBAC_DESIGN.md)

## Vision

The Metadata Engine enables tenant-specific configuration **without changing the
application code or database schema**. It is a foundational platform service.

## Objectives

Allow organizations to configure: Custom Fields, Custom Forms, Validation Rules, Workflows,
Status Lists, Views, Dashboards, Reports.

## Architecture

```
Metadata Engine
├── Modules
├── Field Groups
├── Custom Fields
├── Field Options
├── Field Values
├── Views
├── Validation
├── Forms         (future)
├── Workflows     (future)
└── Dashboards    (future)
```

## Supported Modules

Organizations, Customers, Products, Orders, Drivers, Vehicles, Payments, Invoices.

> Additional modules can be registered **without changing the engine**.

## Custom Field Types

Text · Long Text · Integer · Decimal · Currency · Boolean · Date · Time · DateTime · Email ·
Phone · URL · Dropdown · Multi-select · Radio · Checkbox · File · Image · GPS Location · JSON.

**Future:** Formula · Auto Number · QR Code · Barcode.

## Field Properties

Each field supports: Label · Description · Placeholder · Default Value · Required · Read-only ·
Hidden · Searchable · Filterable · Sortable · Exportable · Unique · Validation Rule ·
Display Order · Active.

## Dynamic Forms

Forms are generated from metadata. Rendering process:

1. Load module definition
2. Load field groups
3. Load custom fields
4. Apply validation
5. Render controls
6. Save values

## Validation

Validation is metadata-driven. Examples: Required · Regex · Min Length · Max Length ·
Numeric Range · Date Range.

## Storage Strategy

| Concern | Table |
| --- | --- |
| Field definitions | `custom_fields` |
| Field options | `custom_field_options` |
| Values | `custom_field_values` |

Core business tables remain unchanged.

## Metadata API

Every configurable module exposes:

```
GET   /metadata
POST  /metadata
PATCH /metadata
```

This allows clients to render dynamic forms consistently. See the **dual API surface**
convention in [API Standards §"Data + Metadata API"](./API_STANDARDS.md#27-adopted-data--metadata-api-surfaces).

## RBAC Integration

Metadata operations require dedicated permissions (`metadata.view`, `metadata.create`,
`metadata.update`, `metadata.delete`, `metadata.publish`). Only authorized users may create
or modify metadata.

## Long-Term Roadmap

1. Custom Fields
2. Form Builder
3. Workflow Builder
4. Report Builder
5. Dashboard Builder
6. Low-Code Platform

## Guiding Principle

> If a tenant requirement can be satisfied through metadata instead of schema changes or
> hard-coded logic, prefer the metadata solution.

Core business entities remain stable. Tenant-specific behavior belongs in the Metadata Engine.
