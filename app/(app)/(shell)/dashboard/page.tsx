'use client'

import Link from 'next/link'
import { useAuth } from '@/lib/auth/auth-provider'
import { useOrg } from '@/lib/hooks/use-org'
import { PageHeader } from '../_components/page-header'

const modules = [
  { label: 'Customers', href: '/customers', desc: 'Manage your customers' },
  { label: 'Products', href: '/products', desc: 'Catalog & pricing' },
  { label: 'Orders', href: '/orders', desc: 'Track and fulfill orders' },
  { label: 'Deliveries', href: '/deliveries', desc: 'Drivers & assignments' },
  { label: 'Finance', href: '/finance', desc: 'Payments & invoices' },
  { label: 'Settings', href: '/settings', desc: 'Organization settings' },
]

export default function DashboardPage() {
  const { user } = useAuth()
  const { data: profile } = useOrg()
  const fullName = [profile?.first_name, profile?.last_name].filter(Boolean).join(' ')

  return (
    <>
      <PageHeader
        title={`Welcome${fullName ? `, ${fullName}` : ''}`}
        description={user?.email ? `Signed in as ${user.email}` : undefined}
      />
      <main className="px-6 py-8">
        <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {modules.map((m) => (
            <Link
              key={m.href}
              href={m.href}
              className="rounded-lg border border-zinc-200 p-5 transition-colors duration-150 hover:border-zinc-400 hover:bg-zinc-50"
            >
              <p className="font-medium">{m.label}</p>
              <p className="mt-1 text-sm text-zinc-500">{m.desc}</p>
            </Link>
          ))}
        </div>
      </main>
    </>
  )
}
