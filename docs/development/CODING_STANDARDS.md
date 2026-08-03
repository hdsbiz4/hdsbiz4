# Coding Standards

> **Version:** 1.0
> **Source:** `HDSBiz4 Coding Standards.pdf`
> **Related:** [Contributing](./CONTRIBUTING.md) · [System Architecture](../architecture/SYSTEM_ARCHITECTURE.md) · [API Standards](../architecture/API_STANDARDS.md)

## General Principles

- Write readable code before clever code.
- Keep functions small and focused.
- Follow SOLID principles where appropriate.
- Prefer composition over inheritance.
- Avoid duplicated logic (DRY).
- Keep modules loosely coupled.

## TypeScript

- Enable **strict mode**.
- Never use `any` unless absolutely unavoidable.
- Prefer `interface` for contracts and `type` for unions.
- Export shared types from `src/types`.

## Naming Conventions

| Element | Convention | Example |
| --- | --- | --- |
| Files | `kebab-case` | `customer-form.tsx`, `order-service.ts`, `role-permission.ts` |
| Components | `PascalCase` | `CustomerForm` |
| Variables | `camelCase` | `customerName` |
| Constants | `UPPER_SNAKE_CASE` | `MAX_PAGE_SIZE` |
| DB tables / columns | `snake_case` | `customer_addresses` |

## Folder Structure

Use **feature-based organization**. Each feature should contain: `components`, `hooks`,
`services`, `validations`, `types`.

## Components

- Keep components focused on one responsibility.
- **Prefer Server Components;** use Client Components only when necessary.
- Extract reusable UI into `components/ui`.

## State Management

| State | Tool |
| --- | --- |
| Local UI state | React state |
| Shared client state | Zustand |
| Server state | TanStack Query |

## Forms

Use **React Hook Form** + **Zod** validation. Validation should exist on **both client and
server**.

## API

- Thin route handlers.
- Business logic in **services**.
- Database access isolated from UI.

## Database

- Use **Supabase CLI migrations only**.
- Never modify production tables manually.
- Use UUID primary keys.
- Enforce Row Level Security (RLS).

## Error Handling

Fail fast · return meaningful error messages · use structured error codes · never expose
sensitive implementation details.

## Logging

Audit important business actions. **Do not log passwords, tokens, or secrets.**

## Security

- Validate all input.
- Never trust the client.
- Always verify authorization.
- Store secrets in environment variables only.

## Performance

Avoid unnecessary queries · select only required columns · paginate large datasets ·
lazy-load large components where appropriate.

## Git Workflow

- `main` → production-ready
- `develop` → active development
- Feature branches → one feature per branch

## Testing *(Future)*

Unit tests · Integration tests · End-to-end tests.

## Documentation

Every major module should document: Purpose · Responsibilities · Public API · Dependencies.

## Code Review Checklist

Readable · Typed · Secure · Tested (when applicable) · Documented · Follows architecture ·
No duplicate logic · Metadata-aware where appropriate.
