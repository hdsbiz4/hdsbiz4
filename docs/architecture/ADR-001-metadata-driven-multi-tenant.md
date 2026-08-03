# ADR-001: Metadata-Driven Multi-Tenant Architecture

> **Status:** Accepted · **Date:** 2026-07-31 · **Project:** HDSBiz4
> **Source:** `ADR-001 Metadata-Driven Multi-Tenant Architecture.pdf`

## Decision

HDSBiz4 will be developed as a **metadata-driven, multi-tenant SaaS platform**.

The application maintains a **stable core database schema** while allowing each
organization (tenant) to configure selected aspects of the system through **metadata**,
rather than requiring database schema changes or code modifications.

Whenever a business requirement differs between organizations, the first architectural
question is:

> **Can this requirement be implemented through metadata instead of hard-coded logic?**

Core security, data integrity, authentication, authorization, and business rules remain
part of the application and database. Configurable tenant-specific behavior is implemented
through the Metadata Engine.

## Platform Core

Shared services used by every business module:

- Organizations
- Authentication
- Authorization (RBAC)
- Metadata Engine
- Configuration
- Audit Logs
- Notifications
- File Management
- *(future)* Feature Flags, Integrations, API Keys, Webhooks

## Metadata Engine

A **first-class platform component**.

- **Initial:** Custom Fields, Field Groups, Field Options, Field Validation, Custom Views.
- **Future:** Custom Forms, Workflow Designer, Approval Flows, Business Rules, Report Designer, Dashboard Builder, Dynamic Menus.

## Multi-Tenant Principles

Each organization must have **complete logical isolation**. Organizations may configure
custom fields, form layouts, status lists, business workflows, reports, dashboards,
notifications, and feature availability — **without modifying the shared database schema**.

## Database & Migration Strategy

- The database schema remains **stable**; tenant-specific configuration is stored as metadata.
- Application code dynamically renders forms, validation, layouts, and selected workflows based on metadata.
- Schema changes are managed **exclusively through Supabase CLI migrations**.
- No production schema changes are made manually.
- **Every migration is committed to Git.**

## Technology Stack

Next.js 16 · React · TypeScript · Tailwind CSS · Supabase · PostgreSQL · Supabase Auth ·
RBAC · Supabase CLI · Prisma (optional) · Zustand · TanStack Query · Zod · React Hook Form.

## Development Principles

- Configuration over customization
- Metadata over hard-coded tenant logic
- Reusable platform services
- Modular feature architecture
- Secure by default
- Row Level Security enabled from the beginning
- API-first thinking
- Version-controlled infrastructure
- Production-ready coding standards

## Long-Term Vision

HDSBiz4 is designed as a **configurable SaaS platform** rather than a single-purpose
application. The architecture should support future expansion without redesigning the
database or core platform, allowing organizations to tailor the system through metadata
while sharing a common, secure, and maintainable codebase.
