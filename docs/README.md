# HDSBiz4 Documentation

Source-of-truth documentation for **HDSBiz4** — a metadata-driven, multi-tenant SaaS
platform for home delivery businesses. These markdown files are distilled from the original
spec PDFs so the code and contributors have a single, versionable reference.

## Architecture

| Document | Purpose |
| --- | --- |
| [System Architecture](./architecture/SYSTEM_ARCHITECTURE.md) | Platform overview, core principles, modules, tech stack, folder structure |
| [ADR-001: Metadata-Driven Multi-Tenant Architecture](./architecture/ADR-001-metadata-driven-multi-tenant.md) | The founding architectural decision |
| [Database Design](./architecture/DATABASE_DESIGN.md) | Schema, common columns, **Global vs Tenant-Owned** rule, tables, RLS, naming |
| [Database Migration Plan](./architecture/DATABASE_MIGRATION_PLAN.md) | Migration philosophy, **layered dependency model**, RLS/seed/rollback rules |
| [Metadata Engine](./architecture/METADATA_ENGINE.md) | Custom fields, field types, dynamic forms, validation, storage strategy |
| [RBAC Design](./architecture/RBAC_DESIGN.md) | Roles, permissions, authorization flow, multi-tenant rules |
| [API Standards](./architecture/API_STANDARDS.md) | REST conventions, response format, auth, tenant rules, **Data + Metadata API** convention |

## Development

| Document | Purpose |
| --- | --- |
| [Coding Standards](./development/CODING_STANDARDS.md) | TypeScript, naming, folder structure, state, forms, security, performance |
| [Contributing](./development/CONTRIBUTING.md) | Setup, env vars, Git Flow, PR process, Definition of Done |
| [Development Roadmap](./development/DEVELOPMENT_ROADMAP.md) | Phases 0–11, milestones, sprint workflow, quality standards |

## Core Guiding Principle

> If a requirement varies between organizations, evaluate whether it belongs in the
> **Metadata Engine** before implementing it as application logic or database schema.
> Stable business entities remain part of the core schema; configurable behavior belongs in metadata.

---

## Distillation notes

These markdown docs were distilled from the original source PDFs/DOCX, now preserved under
[`docs/_sources/`](./_sources) (the original trailing-space `docs ` folder and its duplicate
flat copies have been removed). Three "extension" proposals from the source set were
**adopted** and folded into the relevant docs:

1. **Global vs Tenant-Owned table classification** → [Database Design §5](./architecture/DATABASE_DESIGN.md#5-global-vs-tenant-owned-classification)
2. **Layered dependency migration model (Layer 0–7)** → [Migration Plan §3](./architecture/DATABASE_MIGRATION_PLAN.md#3-layered-dependency-model)
3. **Dual Data + Metadata API surfaces per module** → [API Standards §27](./architecture/API_STANDARDS.md#27-adopted-data--metadata-api-surfaces)

## Status & Reconciliation

Discrepancies between the specs and the **current repository state** (as of distillation).
These are flagged, not yet fixed:

| Area | Spec says | Repo reality | Action |
| --- | --- | --- | --- |
| **Phase 0 "Completed"** | Roadmap lists Supabase CLI, Prisma, Prettier, Husky, `.env.example` as delivered | None of these exist; no `supabase/`, `prisma/`, `.husky/`, prettier config, or env files | Phase 0 is only partially done — finish it or amend the roadmap |
| **Folder structure** | `src/app/`, `src/components/`, `src/features/`, `src/lib/`, … + `src/middleware.ts` | Root-level `app/` (Next.js default); no `src/` tree | Decide `src/` vs root convention before feature work |
| **Supabase client** | Commits "Add Supabase client" / "Add Supabase SSR package" | ✅ Resolved — `lib/supabase/{client,server,proxy}.ts` + root `proxy.ts` added, targeting the cloud project; connectivity verified | — |
| **Env variables** | `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY`, `DATABASE_URL` | ✅ Resolved — `.env.local` (real, gitignored) + committable `.env.example`; `DATABASE_URL` still a placeholder | Fill `DATABASE_URL` when Prisma/migrations start |
| **`node_modules`** | Deps expected installed | Was **entirely missing**; `npm install` has now been run | — |
| **`AGENTS.md` / Next docs** | "Read the relevant guide in `node_modules/next/dist/docs/` before writing code" | ✅ Docs exist (earlier "missing" was only because deps weren't installed). **Breaking change:** Next 16 renamed `middleware` → **`proxy`** (`proxy.ts`, `export function proxy`), and `cookies()` is async | Rule is valid — read `node_modules/next/dist/docs/` before writing Next code |
| **Source docs location** | Contributing references `docs/…` (no space) | ✅ Resolved — sources moved to `docs/_sources/`; trailing-space folder removed | — |

### Source files

The original PDF/DOCX sources are preserved under [`docs/_sources/`](./_sources)
(`architecture/` and `development/`). The old trailing-space `docs ` folder and its
duplicate flat copies have been removed.
