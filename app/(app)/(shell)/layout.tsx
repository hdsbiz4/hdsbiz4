'use client'

import Link from 'next/link'
import { useEffect } from 'react'
import { useRouter } from 'next/navigation'
import { useAuth } from '@/lib/auth/auth-provider'
import { useOrg } from '@/lib/hooks/use-org'
import { Nav } from './_components/nav'

function FullPage({ children }: { children: React.ReactNode }) {
  return (
    <div className="flex flex-1 items-center justify-center text-sm text-zinc-500">
      {children}
    </div>
  )
}

export default function ShellLayout({ children }: { children: React.ReactNode }) {
  const router = useRouter()
  const { user, loading, signOut } = useAuth()
  const { data: profile, isLoading: orgLoading } = useOrg()

  useEffect(() => {
    if (!loading && !user) router.replace('/login')
  }, [loading, user, router])

  useEffect(() => {
    if (!loading && user && !orgLoading && profile && !profile.organization_id) {
      router.replace('/onboarding')
    }
  }, [loading, user, orgLoading, profile, router])

  async function handleSignOut() {
    await signOut()
    router.replace('/login')
  }

  if (loading || !user || orgLoading) return <FullPage>Loading…</FullPage>
  if (!profile?.organization_id) return <FullPage>Loading…</FullPage>

  return (
    <div className="flex min-h-full flex-1">
      <aside className="flex w-56 shrink-0 flex-col border-r border-zinc-200 p-4">
        <Link href="/dashboard" className="px-3 py-2 text-lg font-semibold tracking-tight">
          HDSBiz4
        </Link>
        <p className="mb-4 truncate px-3 text-xs text-zinc-500">
          {profile.organizations?.name ?? '—'}
        </p>
        <Nav />
        <button onClick={handleSignOut} className="btn-outline mt-auto w-full">
          Sign out
        </button>
      </aside>

      <div className="flex flex-1 flex-col">{children}</div>
    </div>
  )
}
