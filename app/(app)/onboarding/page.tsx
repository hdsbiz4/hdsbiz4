'use client'

import { useEffect } from 'react'
import { useRouter } from 'next/navigation'
import { useAuth } from '@/lib/auth/auth-provider'
import { useOrg, useCreateOrganization } from '@/lib/hooks/use-org'

export default function OnboardingPage() {
  const router = useRouter()
  const { user, loading } = useAuth()
  const { data: profile, isLoading } = useOrg()
  const createOrg = useCreateOrganization()

  useEffect(() => {
    if (!loading && !user) router.replace('/login')
  }, [loading, user, router])

  useEffect(() => {
    if (profile?.organization_id) router.replace('/dashboard')
  }, [profile, router])

  if (loading || !user || isLoading || profile?.organization_id) {
    return (
      <div className="flex flex-1 items-center justify-center text-sm text-zinc-500">
        Loading…
      </div>
    )
  }

  async function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault()
    const fd = new FormData(e.currentTarget)
    const name = String(fd.get('name') ?? '').trim()
    if (!name) return
    try {
      await createOrg.mutateAsync(name)
      router.replace('/dashboard')
    } catch {
      // error surfaced below via createOrg.error
    }
  }

  return (
    <div className="flex flex-1 items-center justify-center px-4 py-16">
      <div className="w-full max-w-sm">
        <h1 className="text-2xl font-semibold tracking-tight">Create your organization</h1>
        <p className="mt-1 text-sm text-zinc-500">
          This is your workspace (tenant). You can invite your team afterwards.
        </p>

        {createOrg.error && (
          <p className="mt-4 rounded-md bg-red-50 px-3 py-2 text-sm text-red-600">
            {(createOrg.error as Error).message}
          </p>
        )}

        <form onSubmit={onSubmit} className="mt-6 flex flex-col gap-4">
          <label className="flex flex-col gap-1 text-sm">
            <span className="font-medium">Organization name</span>
            <input type="text" name="name" required placeholder="Acme Deliveries" className="input" />
          </label>
          <button type="submit" disabled={createOrg.isPending} className="btn mt-2">
            {createOrg.isPending ? 'Creating…' : 'Create organization'}
          </button>
        </form>
      </div>
    </div>
  )
}
