import { createBrowserClient } from '@supabase/ssr'
import type { Database } from './types'

/**
 * Singleton Supabase browser client for the client-side app (CSR).
 * Session lives in the browser; auth is refreshed automatically. All data
 * access goes through this client and is protected by Row Level Security.
 */
let client: ReturnType<typeof createBrowserClient<Database>> | null = null

export function getSupabaseBrowserClient() {
  if (!client) {
    client = createBrowserClient<Database>(
      process.env.NEXT_PUBLIC_SUPABASE_URL!,
      process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY!
    )
  }
  return client
}
