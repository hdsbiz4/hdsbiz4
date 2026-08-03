# Contributing to HDSBiz4

> **Source:** `Contributing to HDSBiz4.pdf`
> **Related:** [Coding Standards](./CODING_STANDARDS.md) · [Development Roadmap](./DEVELOPMENT_ROADMAP.md) · [API Standards](../architecture/API_STANDARDS.md)

Welcome to HDSBiz4! This document describes the development workflow, coding expectations,
Git strategy, and contribution process.

## Project Overview

HDSBiz4 is a metadata-driven, multi-tenant SaaS platform built with: Next.js 16, React 19,
TypeScript, Tailwind CSS, Supabase, PostgreSQL, Supabase Auth, Prisma (optional), Zustand,
TanStack Query, React Hook Form, Zod.

> Please review the documentation in the `docs/` directory before contributing.

## Core Principles

Multi-tenant by design · Metadata before customization · Security by default · Type safety ·
Clean architecture · Consistent coding standards · Documentation-first mindset.

## Getting Started

```bash
git clone https://github.com/hdsbiz4/hdsbiz4.git
cd hdsbiz4
npm install
```

### Configure Environment

Create a `.env.local` file using the provided example. Required variables include:

- `NEXT_PUBLIC_SUPABASE_URL`
- `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`
- `DATABASE_URL`

> **Do not commit secrets to Git.**

## Branch Strategy (Git Flow)

**Main branches:** `main` (production-ready) · `develop` (active development).

**Supporting branches:**

```
feature/customer-management
feature/rbac
feature/metadata-engine
bugfix/order-status
hotfix/login-fix
release/v1.0.0
```

## Commit Message Convention

Use clear, descriptive messages. ✅ "Add customer management module", "Implement RBAC
authorization", "Create metadata engine tables". ❌ "Update", "Fix", "Changes", "Test".

## Pull Request Process

Every PR should have a meaningful title, describe the change, reference related issues, pass
linting, pass tests (when available), and update documentation if required.

Reviewers verify: Architecture alignment · Security · Tenant isolation · Metadata support ·
Code quality · Documentation updates.

## Development Workflow

1. Review requirements
2. Review architecture
3. Design database changes
4. Create Supabase migration
5. Implement services
6. Implement API
7. Implement UI
8. Add validation
9. Verify authorization
10. Update documentation

## Standards References

- Coding: [`docs/development/CODING_STANDARDS.md`](./CODING_STANDARDS.md)
- API: [`docs/architecture/API_STANDARDS.md`](../architecture/API_STANDARDS.md)

## Database Standards

Database changes must use Supabase CLI migrations, never modify production manually, include
foreign keys and indexes, enable RLS, and add appropriate policies. **Every migration is
committed to Git.**

## Metadata Awareness

Before adding new columns or changing the schema, ask:

> Can this requirement be implemented through the Metadata Engine instead?

If yes, prefer the metadata-driven approach.

## Security Checklist

Authentication · Authorization · Tenant isolation · Input validation · Secret management ·
SQL injection protection · XSS prevention. **Never expose sensitive data in logs or API
responses.**

## Testing Expectations

When applicable: test new functionality · verify edge cases · check tenant isolation ·
confirm authorization · validate metadata-driven behavior.

## Documentation

Update documentation whenever you add a module, change the database, modify APIs, introduce
new architectural decisions, or update workflows. **Documentation is part of the
implementation.**

## Definition of Done

Code implemented · migrations created · RLS policies applied · APIs documented · validation
complete · authorization verified · documentation updated · linting passes · reviewed ·
merged into `develop`.

## Code of Conduct

Be respectful · provide constructive feedback · follow project standards · keep discussions
professional · prioritize maintainability over shortcuts.
