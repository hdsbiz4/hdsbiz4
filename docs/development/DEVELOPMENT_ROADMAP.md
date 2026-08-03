# Development Roadmap

> **Version:** 1.0 · **Status:** Living Document
> **Project Type:** Metadata-Driven Multi-Tenant SaaS Platform
> **Source:** `HDSBiz4 Development Roadmap.pdf`
> **Related:** [System Architecture](../architecture/SYSTEM_ARCHITECTURE.md) · [Contributing](./CONTRIBUTING.md)

## 1. Vision

Develop HDSBiz4 as a modern, scalable, metadata-driven SaaS platform for home delivery
businesses — supporting multiple organizations (tenants), dynamic configuration, secure data
isolation, and future expansion without major architectural changes.

## 2. Objectives

Build a production-ready SaaS platform · support unlimited tenants · provide configurable
business modules · maintain a stable database schema · enable tenant-specific customization
through metadata · ensure enterprise-grade security and scalability.

## 3. Technology Stack

Frontend: Next.js 16, React 19, TypeScript, Tailwind CSS · Backend: Supabase, PostgreSQL ·
Auth: Supabase Auth · Database: PostgreSQL + RLS · State: Zustand · Data: TanStack Query ·
Validation: Zod + React Hook Form · ORM (optional): Prisma.

## 4. Development Phases

| Phase | Title | Modules / Features | Dependencies |
| --- | --- | --- | --- |
| **0** | Project Foundation | Repo, branch strategy, dev env, CI-ready structure, coding standards, docs, Supabase CLI, Prisma, Prettier, ESLint, Husky | — |
| **1** | Platform Core | Organizations, User Profiles, Authentication, RBAC, Platform Settings, Audit Logs, Notifications, File Storage | None |
| **2** | Metadata Engine | Metadata modules, field groups, custom fields, dropdown options, validation rules, dynamic forms, dynamic grids | Platform Core |
| **3** | CRM | Customers, Customer Addresses, Contacts, Customer Notes (+ search, filters, import, export) | Metadata Engine |
| **4** | Product Management | Categories, Products, Pricing, Units *(future: Inventory, Warehouses)* | — |
| **5** | Order Management | Orders, Order Items, Status History, Returns | — |
| **6** | Delivery Management | Drivers, Vehicles, Assignments, Delivery Tracking *(future: GPS, Route Optimization)* | — |
| **7** | Finance | Payments, Invoices, Expenses *(future: Accounting Integration)* | — |
| **8** | Reporting | Dashboards, Operational/Financial/Customer Reports *(future: Custom Report Builder)* | — |
| **9** | Workflow Engine | Approval Flows, Business Rules, Conditional Logic, Automation | — |
| **10** | Integrations | WhatsApp, SMS, Email, Payment Gateways, Google Maps, ERP, Accounting, Shipping | — |
| **11** | Marketplace | Third-party plugins, Public APIs, Extension framework | — |

> **Phase 0 status:** the roadmap marks Phase 0 ✅ **Completed**, but several listed
> deliverables (Supabase CLI config, Prisma, Prettier, Husky, `.env.example`) are **not yet
> present in the repo**. See [reconciliation notes](../README.md#status--reconciliation).
> Metadata support is **enabled** for Phases 3–7.

## 5. Development Workflow

```
Requirement → Architecture Review → Database Design → API Design → UI Design
→ Development → Testing → Code Review → Merge to Develop → Release to Main
```

## 6. Git Strategy

Branches: `main`, `develop`, `feature/*`, `hotfix/*`, `release/*`.
Merge strategy: **Feature → Develop → Main**.

## 7. Sprint Workflow (per feature)

1. Database
2. API
3. Service Layer
4. UI
5. Validation
6. Authorization
7. Audit Logging
8. Testing
9. Documentation

## 8. Definition of Done

Database migration created · RLS policies implemented · API completed · authorization
verified · validation added · metadata support considered · audit logging added ·
documentation updated · code reviewed · merged into `develop`.

## 9. Quality Standards

Every module must be: Type-safe · Responsive · Secure · Metadata-aware · Tenant-aware ·
Accessible · Performant · Documented.

## 10. Guiding Principles

Multi-tenant by design · Configuration over customization · Metadata before schema changes ·
Security by default · Thin APIs, rich service layer · Stable database schema · Modular
architecture · API-first development · Documentation-first mindset.

## 11. Immediate Next Milestones

1. Design Platform Core database schema
2. Create initial Supabase migrations
3. Implement Row Level Security (RLS)
4. Build authentication and user profiles
5. Implement RBAC
6. Build Organization Management
7. Build Metadata Engine (Phase 1)
8. Develop CRM module
9. Develop Product Management
10. Develop Order Management
