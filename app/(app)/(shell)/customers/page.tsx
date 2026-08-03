'use client'

import Link from 'next/link'
import { useCustomers, useDeleteCustomer } from '@/lib/hooks/use-customers'
import { PageHeader } from '../_components/page-header'

export default function CustomersPage() {
  const { data: customers = [], isLoading } = useCustomers()
  const del = useDeleteCustomer()

  return (
    <>
      <PageHeader
        title="Customers"
        description={
          isLoading
            ? 'Loading…'
            : `${customers.length} customer${customers.length === 1 ? '' : 's'}`
        }
        action={
          <Link href="/customers/new" className="btn">
            New customer
          </Link>
        }
      />
      <main className="px-6 py-6">
        {!isLoading && customers.length === 0 ? (
          <div className="rounded-lg border border-dashed border-zinc-300 px-6 py-16 text-center">
            <p className="text-sm font-medium text-zinc-700">No customers yet</p>
            <p className="mt-1 text-sm text-zinc-500">Add your first customer to get started.</p>
            <Link href="/customers/new" className="btn mt-4">
              New customer
            </Link>
          </div>
        ) : (
          <div className="overflow-x-auto rounded-lg border border-zinc-200">
            <table className="w-full text-sm">
              <thead>
                <tr className="border-b border-zinc-200 text-left text-zinc-500">
                  <th className="px-4 py-3 font-medium">Name</th>
                  <th className="px-4 py-3 font-medium">Email</th>
                  <th className="px-4 py-3 font-medium">Phone</th>
                  <th className="px-4 py-3 font-medium">Status</th>
                  <th className="px-4 py-3" />
                </tr>
              </thead>
              <tbody>
                {customers.map((c) => {
                  const name = [c.first_name, c.last_name].filter(Boolean).join(' ') || '—'
                  return (
                    <tr
                      key={c.id}
                      className="border-b border-zinc-100 last:border-0 hover:bg-zinc-50"
                    >
                      <td className="px-4 py-3 font-medium">{name}</td>
                      <td className="px-4 py-3 text-zinc-600">{c.email ?? '—'}</td>
                      <td className="px-4 py-3 text-zinc-600">{c.phone ?? '—'}</td>
                      <td className="px-4 py-3">
                        <span className="rounded-full bg-zinc-100 px-2 py-0.5 text-xs text-zinc-700">
                          {c.status}
                        </span>
                      </td>
                      <td className="px-4 py-3 text-right">
                        <button
                          onClick={() => del.mutate(c.id)}
                          disabled={del.isPending}
                          className="cursor-pointer text-sm text-zinc-500 transition-colors hover:text-red-600 disabled:opacity-50"
                        >
                          Delete
                        </button>
                      </td>
                    </tr>
                  )
                })}
              </tbody>
            </table>
          </div>
        )}
      </main>
    </>
  )
}
