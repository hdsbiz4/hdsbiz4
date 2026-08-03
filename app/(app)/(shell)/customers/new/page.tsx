'use client'

import Link from 'next/link'
import { useState } from 'react'
import { useRouter } from 'next/navigation'
import { useAuth } from '@/lib/auth/auth-provider'
import { useOrg } from '@/lib/hooks/use-org'
import { useCreateCustomer } from '@/lib/hooks/use-customers'
import { PageHeader } from '../../_components/page-header'

export default function NewCustomerPage() {
  const router = useRouter()
  const { user } = useAuth()
  const { data: profile } = useOrg()
  const create = useCreateCustomer()
  const [error, setError] = useState<string | null>(null)

  async function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault()
    setError(null)
    if (!user || !profile?.organization_id) return

    const fd = new FormData(e.currentTarget)
    const first = String(fd.get('first_name') ?? '').trim()
    const last = String(fd.get('last_name') ?? '').trim()
    const email = String(fd.get('email') ?? '').trim()
    const phone = String(fd.get('phone') ?? '').trim()
    const code = String(fd.get('customer_code') ?? '').trim()

    if (!first && !last && !email && !phone) {
      setError('Enter at least a name, email, or phone.')
      return
    }

    try {
      await create.mutateAsync({
        organizationId: profile.organization_id,
        userId: user.id,
        first_name: first,
        last_name: last,
        email,
        phone,
        customer_code: code,
      })
      router.replace('/customers')
    } catch (err) {
      setError((err as Error).message)
    }
  }

  return (
    <>
      <PageHeader
        title="New customer"
        action={
          <Link href="/customers" className="btn-outline">
            Cancel
          </Link>
        }
      />
      <main className="px-6 py-6">
        <form onSubmit={onSubmit} className="flex max-w-lg flex-col gap-4">
          {error && (
            <p className="rounded-md bg-red-50 px-3 py-2 text-sm text-red-600">{error}</p>
          )}
          <div className="flex gap-3">
            <label className="flex flex-1 flex-col gap-1 text-sm">
              <span className="font-medium">First name</span>
              <input type="text" name="first_name" className="input" />
            </label>
            <label className="flex flex-1 flex-col gap-1 text-sm">
              <span className="font-medium">Last name</span>
              <input type="text" name="last_name" className="input" />
            </label>
          </div>
          <label className="flex flex-col gap-1 text-sm">
            <span className="font-medium">Customer code</span>
            <input type="text" name="customer_code" placeholder="Optional" className="input" />
          </label>
          <label className="flex flex-col gap-1 text-sm">
            <span className="font-medium">Email</span>
            <input type="email" name="email" className="input" />
          </label>
          <label className="flex flex-col gap-1 text-sm">
            <span className="font-medium">Phone</span>
            <input type="tel" name="phone" className="input" />
          </label>
          <button type="submit" disabled={create.isPending} className="btn mt-2 self-start">
            {create.isPending ? 'Creating…' : 'Create customer'}
          </button>
        </form>
      </main>
    </>
  )
}
