# API Standards

> **Version:** 1.0 · **Status:** Living Document · **Architecture:** Backend for Frontend (BFF)
> **Source:** `HDSBiz4 API Standards extended.pdf`
> **Related:** [System Architecture](./SYSTEM_ARCHITECTURE.md) · [Metadata Engine](./METADATA_ENGINE.md) · [RBAC Design](./RBAC_DESIGN.md)

## 1. Purpose

Defines the API design standards for HDSBiz4. All APIs must follow these conventions to
ensure consistency, maintainability, security, and scalability.

## 2. API Architecture

```
Browser / Mobile App
        ↓
Next.js Route Handlers (app/api)
        ↓
Business Services
        ↓
Supabase
        ↓
PostgreSQL
```

**Business logic must never be placed directly in UI components.**

## 3. API Principles

Every API should be: RESTful · Stateless · Secure · Versionable · Type-safe · Consistent ·
Tenant-aware · Well documented.

## 4. Versioning

Current version: **`v1`** — e.g. `/api/v1/customers`, `/api/v1/orders`, `/api/v1/products`.
Breaking changes require a new API version (`/api/v2/`).

## 5. Resource Naming

Use **plural nouns**. ✅ `customers`, `products`, `orders`, `drivers`.
❌ `getCustomers`, `createOrder`, `updateDriver`.

## 6. HTTP Methods

| Method | Use |
| --- | --- |
| `GET` | Retrieve data |
| `POST` | Create data |
| `PUT` | Replace resource |
| `PATCH` | Partial update |
| `DELETE` | **Soft delete** unless otherwise specified |

## 7. URL Structure

| Kind | Example |
| --- | --- |
| Collection | `GET /api/v1/customers` |
| Single resource | `GET /api/v1/customers/{id}` |
| Nested resource | `GET /api/v1/customers/{id}/addresses` |
| Custom action | `POST /api/v1/orders/{id}/assign-driver` |

## 8. Standard Response Format

**Success**
```json
{ "success": true, "data": {}, "message": "Request completed successfully" }
```

**Failure**
```json
{ "success": false, "error": { "code": "CUSTOMER_NOT_FOUND", "message": "Customer not found." } }
```

## 9. HTTP Status Codes

`200` OK · `201` Created · `204` No Content · `400` Bad Request · `401` Unauthorized ·
`403` Forbidden · `404` Not Found · `409` Conflict · `422` Validation Error ·
`429` Too Many Requests · `500` Internal Server Error.

## 10. Pagination

**Request:** `GET /api/v1/customers?page=1&pageSize=25`

**Response**
```json
{
  "success": true,
  "data": [],
  "pagination": { "page": 1, "pageSize": 25, "totalRecords": 240, "totalPages": 10 }
}
```

## 11. Filtering

`GET /api/v1/orders?status=Pending` · multiple: `GET /api/v1/orders?status=Pending&driver=123`.

## 12. Sorting

Ascending `sort=name` · descending `sort=-created_at`. Example: `GET /api/v1/customers?sort=-created_at`.

## 13. Searching

`GET /api/v1/customers?search=Ali`. Search should support name, phone, email, customer code
(depending on the resource).

## 14. Authentication

Uses **Supabase Auth**. The authenticated user is required for protected endpoints. Public
endpoints must be explicitly defined.

## 15. Authorization

Every request must verify: **Authentication · Organization membership · Required
permissions.** Never rely solely on client-side authorization.

## 16. Multi-Tenant Rules

Every request operates within the authenticated user's organization. **Clients must never
send `organization_id` in the request body** for tenant-owned resources — the server
determines the organization from the authenticated user and applies it automatically.

## 17. Validation

All incoming data must be validated using **Zod** (required fields, length, data types,
email/phone format, business rules). Invalid data returns **HTTP 422**.

## 18. Error Codes

Stable, client-facing codes: `CUSTOMER_NOT_FOUND`, `INVALID_ORDER_STATUS`,
`PERMISSION_DENIED`, `PRODUCT_OUT_OF_STOCK`, `DUPLICATE_EMAIL`. Error codes should remain
stable for client applications.

## 19. Audit Logging

These actions create audit log entries: Create · Update · Delete · Login · Logout · Role
Changes · Permission Changes · Organization Settings Changes.

## 20. Metadata Support

Endpoints should support metadata where applicable:
```json
{ "data": { "customer": {}, "customFields": [] } }
```
This allows dynamic forms to render tenant-specific fields.

## 21. File Uploads

Files are stored in **Supabase Storage**. Metadata (path, size, MIME type) is stored in the
database. Uploads must be validated for type and size.

## 22. Idempotency

Sensitive operations (e.g. payment creation) should support **idempotency keys** to prevent
duplicate processing.

## 23. Rate Limiting

*(Future)* Rate limiting should protect public and authentication endpoints.

## 24. API Documentation

Every endpoint documents: Purpose · Authentication requirements · Required permissions ·
Request schema · Response schema · Error responses · Example requests.

## 25. Service Layer Pattern

```
app/api/ → Route Handler → Service → Repository / Supabase Client → Database
```
Route handlers should remain **thin**; business logic lives in services.

## 26. API Checklist

Before adding an endpoint: RESTful URL · correct HTTP method · Zod validation ·
authentication · authorization · tenant isolation · audit logging · consistent response
format · error handling · documentation.

## 27. Adopted: Data + Metadata API surfaces

> ✅ **Adopted convention** (enhancement from `API Standards extended.pdf`). Because HDSBiz4
> is metadata-driven, **every business module exposes two related API surfaces**:
>
> 1. **Data API** — the actual business records.
> 2. **Metadata API** — field definitions, layouts, validation rules, and configuration.

```
GET /api/v1/customers            GET /api/v1/customers/metadata
GET /api/v1/orders               GET /api/v1/orders/metadata
```

This lets the frontend build dynamic forms and grids **without hardcoding field
definitions**, making the Metadata Engine a first-class part of the API rather than an
implementation detail.
