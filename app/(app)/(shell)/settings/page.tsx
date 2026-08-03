'use client'

import { useState } from 'react'
import { useOrg, useUpdateOrganization } from '@/lib/hooks/use-org'
import { PageHeader } from '../_components/page-header'

export default function SettingsPage() {
  const { data: profile } = useOrg()
  const org = profile?.organizations
  const update = useUpdateOrganization()
  const [saved, setSaved] = useState(false)
  const [error, setError] = useState<string | null>(null)

  async function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault()
    setSaved(false)
    setError(null)
    if (!org) return
    const fd = new FormData(e.currentTarget)
    const name = String(fd.get('name') ?? '').trim()
    if (!name) {
      setError('Organization name is required.')
      return
    }
    try {
      await update.mutateAsync({ id: org.id, name })
      setSaved(true)
    } catch (err) {
      setError((err as Error).message)
    }
  }

  return (
    <>
      <PageHeader title="Settings" description="Organization settings" />
      <main className="px-6 py-6">
        <form onSubmit={onSubmit} className="flex max-w-lg flex-col gap-4">
          {saved && (
            <p className="rounded-md bg-zinc-100 px-3 py-2 text-sm text-zinc-700">Saved.</p>
          )}
          {error && (
            <p className="rounded-md bg-red-50 px-3 py-2 text-sm text-red-600">{error}</p>
          )}

          <label className="flex flex-col gap-1 text-sm">
            <span className="font-medium">Organization name</span>
            <input
              key={org?.id}
              type="text"
              name="name"
              required
              defaultValue={org?.name ?? ''}
              className="input"
            />
          </label>

          <dl className="grid grid-cols-2 gap-4 rounded-lg border border-zinc-200 p-4 text-sm">
            <div>
              <dt className="text-zinc-500">Slug</dt>
              <dd className="font-medium">{org?.slug ?? '—'}</dd>
            </div>
            <div>
              <dt className="text-zinc-500">Currency</dt>
              <dd className="font-medium">{org?.currency ?? '—'}</dd>
            </div>
            <div>
              <dt className="text-zinc-500">Timezone</dt>
              <dd className="font-medium">{org?.timezone ?? '—'}</dd>
            </div>
            <div>
              <dt className="text-zinc-500">Status</dt>
              <dd className="font-medium">{org?.status ?? '—'}</dd>
            </div>
          </dl>

          <button type="submit" disabled={update.isPending} className="btn mt-2 self-start">
            {update.isPending ? 'Saving…' : 'Save changes'}
          </button>
        </form>
      </main>
    </>
  )
}
