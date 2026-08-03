export function PageHeader({
  title,
  description,
  action,
}: {
  title: string
  description?: string
  action?: React.ReactNode
}) {
  return (
    <header className="flex items-start justify-between border-b border-zinc-200 px-6 py-5">
      <div>
        <h1 className="text-xl font-semibold tracking-tight">{title}</h1>
        {description && <p className="mt-1 text-sm text-zinc-500">{description}</p>}
      </div>
      {action}
    </header>
  )
}

export function ComingSoon({ module }: { module: string }) {
  return (
    <div className="flex flex-1 items-center justify-center px-6 py-16">
      <div className="text-center">
        <p className="text-sm font-medium text-zinc-700">{module}</p>
        <p className="mt-1 text-sm text-zinc-500">This module is coming soon.</p>
      </div>
    </div>
  )
}
