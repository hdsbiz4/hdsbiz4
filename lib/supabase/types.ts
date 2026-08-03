/**
 * Hand-maintained database types for the tables used so far (Phase 1 — Platform
 * Core). Once the Supabase CLI / a personal access token is available, replace
 * this with generated types:
 *
 *   supabase gen types typescript --project-id <ref> > lib/supabase/types.ts
 */

export type Database = {
  public: {
    Tables: {
      organizations: {
        Row: {
          id: string
          name: string
          slug: string
          email: string | null
          phone: string | null
          logo_url: string | null
          timezone: string
          currency: string
          status: string
          created_at: string
          updated_at: string
          created_by: string | null
          updated_by: string | null
        }
        Insert: {
          id?: string
          name: string
          slug: string
          email?: string | null
          phone?: string | null
          logo_url?: string | null
          timezone?: string
          currency?: string
          status?: string
          created_by?: string | null
          updated_by?: string | null
        }
        Update: Partial<Database['public']['Tables']['organizations']['Insert']>
        Relationships: []
      }
      profiles: {
        Row: {
          id: string
          organization_id: string | null
          first_name: string | null
          last_name: string | null
          phone: string | null
          avatar_url: string | null
          is_active: boolean
          created_at: string
          updated_at: string
          created_by: string | null
          updated_by: string | null
        }
        Insert: {
          id: string
          organization_id?: string | null
          first_name?: string | null
          last_name?: string | null
          phone?: string | null
          avatar_url?: string | null
          is_active?: boolean
        }
        Update: Partial<Database['public']['Tables']['profiles']['Insert']>
        Relationships: [
          {
            foreignKeyName: 'profiles_organization_id_fkey'
            columns: ['organization_id']
            isOneToOne: false
            referencedRelation: 'organizations'
            referencedColumns: ['id']
          },
        ]
      }
      roles: {
        Row: {
          id: string
          organization_id: string
          name: string
          description: string | null
          is_system: boolean
          created_at: string
          updated_at: string
          created_by: string | null
          updated_by: string | null
        }
        Insert: {
          id?: string
          organization_id: string
          name: string
          description?: string | null
          is_system?: boolean
        }
        Update: Partial<Database['public']['Tables']['roles']['Insert']>
        Relationships: []
      }
      permissions: {
        Row: {
          id: string
          action: string
          category: string
          description: string | null
          created_at: string
          updated_at: string
        }
        Insert: {
          id?: string
          action: string
          category: string
          description?: string | null
        }
        Update: Partial<Database['public']['Tables']['permissions']['Insert']>
        Relationships: []
      }
      user_roles: {
        Row: {
          id: string
          organization_id: string
          user_id: string
          role_id: string
          created_at: string
          updated_at: string
          created_by: string | null
          updated_by: string | null
        }
        Insert: {
          id?: string
          organization_id: string
          user_id: string
          role_id: string
        }
        Update: Partial<Database['public']['Tables']['user_roles']['Insert']>
        Relationships: []
      }
      role_permissions: {
        Row: {
          id: string
          organization_id: string
          role_id: string
          permission_id: string
          created_at: string
          updated_at: string
          created_by: string | null
          updated_by: string | null
        }
        Insert: {
          id?: string
          organization_id: string
          role_id: string
          permission_id: string
        }
        Update: Partial<Database['public']['Tables']['role_permissions']['Insert']>
        Relationships: []
      }
      customers: {
        Row: {
          id: string
          organization_id: string
          customer_code: string | null
          first_name: string | null
          last_name: string | null
          email: string | null
          phone: string | null
          status: string
          created_at: string
          updated_at: string
          created_by: string | null
          updated_by: string | null
        }
        Insert: {
          id?: string
          organization_id: string
          customer_code?: string | null
          first_name?: string | null
          last_name?: string | null
          email?: string | null
          phone?: string | null
          status?: string
          created_by?: string | null
        }
        Update: Partial<Database['public']['Tables']['customers']['Insert']>
        Relationships: []
      }
    }
    Views: Record<string, never>
    Functions: {
      current_org_id: {
        Args: Record<string, never>
        Returns: string
      }
      seed_default_roles: {
        Args: { p_org_id: string }
        Returns: undefined
      }
    }
    Enums: Record<string, never>
    CompositeTypes: Record<string, never>
  }
}
