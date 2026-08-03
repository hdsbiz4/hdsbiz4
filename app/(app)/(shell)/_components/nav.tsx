'use client'

import Link from 'next/link'
import { usePathname } from 'next/navigation'

const links = [
  { href: '/dashboard', label: 'Dashboard' },
  { href: '/customers', label: 'Customers' },
  { href: '/products', label: 'Products' },
  { href: '/orders', label: 'Orders' },
  { href: '/deliveries', label: 'Deliveries' },
  { href: '/finance', label: 'Finance' },
  { href: '/settings', label: 'Settings' },
]

export function Nav() {
  const pathname = usePathname()

  return (
    <nav className="flex flex-col gap-1">
      {links.map((link) => {
        const active =
          pathname === link.href || pathname.startsWith(link.href + '/')
        return (
          <Link
            key={link.href}
            href={link.href}
            className={`rounded-md px-3 py-2 text-sm font-medium transition-colors duration-150 ${
              active
                ? 'bg-black text-white'
                : 'text-zinc-600 hover:bg-zinc-100 hover:text-black'
            }`}
          >
            {link.label}
          </Link>
        )
      })}
    </nav>
  )
}
