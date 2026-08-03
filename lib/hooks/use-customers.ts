'use client'

import { useMutation, useQuery, useQueryClient } from '@tanstack/react-query'
import { getSupabaseBrowserClient } from '@/lib/supabase/client'
import type { Database } from '@/lib/supabase/types'

export type Customer = Database['public']['Tables']['customers']['Row']

export function useCustomers() {
  const supabase = getSupabaseBrowserClient()
  return useQuery({
    queryKey: ['customers'],
    queryFn: async (): Promise<Customer[]> => {
      const { data, error } = await supabase
        .from('customers')
        .select('*')
        .order('created_at', { ascending: false })
      if (error) throw error
      return data ?? []
    },
  })
}

export type CreateCustomerInput = {
  organizationId: string
  userId: string
  first_name?: string
  last_name?: string
  email?: string
  phone?: string
  customer_code?: string
}

export function useCreateCustomer() {
  const supabase = getSupabaseBrowserClient()
  const qc = useQueryClient()
  return useMutation({
    mutationFn: async (input: CreateCustomerInput) => {
      const { error } = await supabase.from('customers').insert({
        organization_id: input.organizationId,
        created_by: input.userId,
        first_name: input.first_name || null,
        last_name: input.last_name || null,
        email: input.email || null,
        phone: input.phone || null,
        customer_code: input.customer_code || null,
      })
      if (error) throw error
    },
    onSuccess: () => qc.invalidateQueries({ queryKey: ['customers'] }),
  })
}

export function useDeleteCustomer() {
  const supabase = getSupabaseBrowserClient()
  const qc = useQueryClient()
  return useMutation({
    mutationFn: async (id: string) => {
      const { error } = await supabase.from('customers').delete().eq('id', id)
      if (error) throw error
    },
    onSuccess: () => qc.invalidateQueries({ queryKey: ['customers'] }),
  })
}
