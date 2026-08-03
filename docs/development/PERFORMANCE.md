# Performance & Rendering

> How HDSBiz4 renders, why, and the optimizations applied.

## Rendering model: client-side (CSR)

The authenticated app is a **client-side React SPA** built on Next.js:

- Data access is done in the browser via the singleton Supabase client
  (`lib/supabase/client.ts`) and **TanStack Query** (`lib/hooks/*`).
- Auth is client-side (`lib/auth/auth-provider.tsx`) via `onAuthStateChange`;
  route guarding happens in the client shell layout.
- There is **no server-side data fetching, no server actions, and no proxy** —
  those were removed in the CSR migration.

### Why CSR here

A benchmark of the previous **SSR** implementation (production build) showed the
cost was entirely **sequential network round-trips from the server to Supabase**,
each ~220ms from this location:

| Request (SSR, prod, N=12) | avg |
| --- | --- |
| authed `/dashboard` (full SSR render) | **995 ms** |
| `/login` (no DB) | 33 ms |
| `/dashboard` redirect, signed out (proxy only) | 3 ms |
| 1× `auth.getUser()` round-trip | 231 ms |
| 1× profiles query round-trip | 223 ms |

The dashboard was making ~4 serial Supabase calls per request. CSR removes the
server as a middleman: the session lives in the browser, TanStack Query caches
results, and navigation between modules is instant (no full server re-render).

## Optimizations applied

1. **Local JWT verification** — `auth.getClaims()` verifies the token signature
   locally against the cached JWKS (when the project uses asymmetric signing
   keys), instead of a network `getUser()` on every check.
   → `lib/auth/auth-provider.tsx`
2. **Single joined query** — the profile and its organization are fetched in one
   PostgREST-embedded query (`profiles?select=*,organizations(*)`) instead of two
   sequential round-trips.
   → `lib/hooks/use-org.ts` (`useOrg`)
3. **Region co-location** *(deployment, not code)* — each Supabase round-trip
   here is ~220ms, which is **network latency to the project's region**. Deploy
   the app in the **same region** as the Supabase project; that turns ~220ms
   calls into single-digit/low-tens of ms. Verify the project region in the
   Supabase dashboard and match your hosting region (e.g. Vercel region).

## Caching notes

TanStack Query is configured with `staleTime: 30s` and
`refetchOnWindowFocus: false` (`app/providers.tsx`). The org lookup is fetched
once by the shell layout and reused by the pages beneath it; mutations
(`useCreateCustomer`, `useUpdateOrganization`, …) invalidate the relevant query
keys so lists refresh without a full reload.
