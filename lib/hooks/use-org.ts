'use client'

import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { getSupabaseBrowserClient } from '@/lib/supabase/client'
import { useAuth } from '@/lib/auth/auth-provider'
import type { Database } from '@/lib/supabase/types'

type Org = Database['public']['Tables']['organizations']['Row']
type Profile = Database['public']['Tables']['profiles']['Row']
export type ProfileWithOrg = Profile & { organizations: Org | null }

function slugify(input: string): string {
  return (
    input
      .toLowerCase()
      .trim()
      .replace(/[^a-z0-9]+/g, '-')
      .replace(/^-+|-+$/g, '')
      .slice(0, 40) || 'org'
  )
}

/**
 * Optimization #2 — fetch the profile and its organization in a SINGLE joined
 * query (PostgREST embedding) instead of two sequential round-trips.
 */
export function useOrg() {
  const { user } = useAuth()
  const supabase = getSupabaseBrowserClient()

  return useQuery({
    queryKey: ['org', user?.id],
    enabled: !!user,
    queryFn: async (): Promise<ProfileWithOrg> => {
      const { data, error } = await supabase
        .from('profiles')
        .select('*, organizations(*)')
        .eq('id', user!.id)
        .single()
      if (error) throw error
      return data as unknown as ProfileWithOrg
    },
  })
}

export function useCreateOrganization() {
  const { user } = useAuth()
  const supabase = getSupabaseBrowserClient()
  const qc = useQueryClient()

  return useMutation({
    mutationFn: async (name: string) => {
      if (!user) throw new Error('Not authenticated')
      // Generate the id client-side so we don't need to read the row back under
      // RLS (the profile has no organization_id yet).
      const orgId = crypto.randomUUID()
      const slug = `${slugify(name)}-${orgId.slice(0, 6)}`

      const { error: orgErr } = await supabase
        .from('organizations')
        .insert({ id: orgId, name, slug, created_by: user.id })
      if (orgErr) throw orgErr

      const { error: profileErr } = await supabase
        .from('profiles')
        .update({ organization_id: orgId })
        .eq('id', user.id)
      if (profileErr) throw profileErr

      await supabase.rpc('seed_default_roles', { p_org_id: orgId })
      return orgId
    },
    onSuccess: () => qc.invalidateQueries({ queryKey: ['org', user?.id] }),
  })
}

export function useUpdateOrganization() {
  const { user } = useAuth()
  const supabase = getSupabaseBrowserClient()
  const qc = useQueryClient()

  return useMutation({
    mutationFn: async ({ id, name }: { id: string; name: string }) => {
      const { error } = await supabase.from('organizations').update({ name }).eq('id', id)
      if (error) throw error
    },
    onSuccess: () => qc.invalidateQueries({ queryKey: ['org', user?.id] }),
  })
}
