'use client'

import { useEffect, useState } from 'react'
import Link from 'next/link'
import { useRouter } from 'next/navigation'
import { getSupabaseBrowserClient } from '@/lib/supabase/client'
import { useAuth } from '@/lib/auth/auth-provider'

export default function RegisterPage() {
  const router = useRouter()
  const supabase = getSupabaseBrowserClient()
  const { user, loading } = useAuth()
  const [error, setError] = useState<string | null>(null)
  const [message, setMessage] = useState<string | null>(null)
  const [pending, setPending] = useState(false)

  useEffect(() => {
    if (!loading && user) router.replace('/dashboard')
  }, [loading, user, router])

  async function onSubmit(e: React.FormEvent<HTMLFormElement>) {
    e.preventDefault()
    setPending(true)
    setError(null)
    const fd = new FormData(e.currentTarget)
    const { data, error } = await supabase.auth.signUp({
      email: String(fd.get('email') ?? ''),
      password: String(fd.get('password') ?? ''),
      options: {
        data: {
          first_name: String(fd.get('first_name') ?? ''),
          last_name: String(fd.get('last_name') ?? ''),
        },
      },
    })
    if (error) {
      setError(error.message)
      setPending(false)
      return
    }
    if (!data.session) {
      setMessage('Check your email to confirm your account, then sign in.')
      setPending(false)
      return
    }
    router.replace('/onboarding')
  }

  return (
    <div className="flex flex-1 items-center justify-center px-4 py-16">
      <div className="w-full max-w-sm">
        <h1 className="text-2xl font-semibold tracking-tight">Create your account</h1>
        <p className="mt-1 text-sm text-zinc-500">Start using HDSBiz4.</p>

        {message && (
          <p className="mt-4 rounded-md bg-zinc-100 px-3 py-2 text-sm text-zinc-700">{message}</p>
        )}
        {error && (
          <p className="mt-4 rounded-md bg-red-50 px-3 py-2 text-sm text-red-600">{error}</p>
        )}

        <form onSubmit={onSubmit} className="mt-6 flex flex-col gap-4">
          <div className="flex gap-3">
            <label className="flex flex-1 flex-col gap-1 text-sm">
              <span className="font-medium">First name</span>
              <input type="text" name="first_name" autoComplete="given-name" className="input" />
            </label>
            <label className="flex flex-1 flex-col gap-1 text-sm">
              <span className="font-medium">Last name</span>
              <input type="text" name="last_name" autoComplete="family-name" className="input" />
            </label>
          </div>
          <label className="flex flex-col gap-1 text-sm">
            <span className="font-medium">Email</span>
            <input type="email" name="email" required autoComplete="email" className="input" />
          </label>
          <label className="flex flex-col gap-1 text-sm">
            <span className="font-medium">Password</span>
            <input
              type="password"
              name="password"
              required
              minLength={6}
              autoComplete="new-password"
              className="input"
            />
          </label>
          <button type="submit" disabled={pending} className="btn mt-2">
            {pending ? 'Creating…' : 'Create account'}
          </button>
        </form>

        <p className="mt-6 text-sm text-zinc-500">
          Already have an account?{' '}
          <Link href="/login" className="font-medium text-black underline">
            Sign in
          </Link>
        </p>
      </div>
    </div>
  )
}
