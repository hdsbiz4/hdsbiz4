// Apply SQL migrations to the hosted Supabase project via the Management API.
//
// Usage:
//   SUPABASE_ACCESS_TOKEN=sbp_xxx node --env-file=.env.local scripts/apply-migrations.mjs
//   (or: npm run db:migrate  — after exporting SUPABASE_ACCESS_TOKEN)
//
// The access token is a Supabase *personal access token* (starts with `sbp_`),
// created at https://supabase.com/dashboard/account/tokens. It is NOT the
// publishable/anon key and is never written to disk by this script.

import { readdir, readFile } from 'node:fs/promises'
import { fileURLToPath } from 'node:url'
import { dirname, join } from 'node:path'

const __dirname = dirname(fileURLToPath(import.meta.url))
const MIGRATIONS_DIR = join(__dirname, '..', 'supabase', 'migrations')

const token = process.env.SUPABASE_ACCESS_TOKEN
const url = process.env.NEXT_PUBLIC_SUPABASE_URL

if (!token) {
  console.error('❌ SUPABASE_ACCESS_TOKEN is not set (personal access token, sbp_...).')
  console.error('   Create one at https://supabase.com/dashboard/account/tokens')
  process.exit(1)
}
if (!url) {
  console.error('❌ NEXT_PUBLIC_SUPABASE_URL is not set (run with --env-file=.env.local).')
  process.exit(1)
}

const ref = new URL(url).hostname.split('.')[0]
const API = `https://api.supabase.com/v1/projects/${ref}/database/query`

async function runSql(query) {
  const res = await fetch(API, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${token}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify({ query }),
  })
  const text = await res.text()
  let body
  try {
    body = text ? JSON.parse(text) : null
  } catch {
    body = text
  }
  if (!res.ok) {
    const msg = body && body.message ? body.message : text || res.statusText
    throw new Error(msg)
  }
  return body
}

async function main() {
  console.log(`→ Target project: ${ref}`)

  // Track applied migrations so a later `supabase db push` won't re-run them.
  await runSql(`
    create schema if not exists supabase_migrations;
    create table if not exists supabase_migrations.schema_migrations (
      version text primary key,
      name text,
      inserted_at timestamptz not null default now()
    );
  `)

  const files = (await readdir(MIGRATIONS_DIR))
    .filter((f) => f.endsWith('.sql'))
    .sort()

  console.log(`→ Found ${files.length} migration(s)\n`)

  for (const file of files) {
    const version = file.split('_')[0]
    const name = file.replace(/^\d+_/, '').replace(/\.sql$/, '')
    const sql = await readFile(join(MIGRATIONS_DIR, file), 'utf8')
    process.stdout.write(`  ${file} ... `)
    try {
      await runSql(sql)
      await runSql(
        `insert into supabase_migrations.schema_migrations (version, name)
         values ('${version}', '${name}') on conflict (version) do nothing;`
      )
      console.log('OK')
    } catch (err) {
      console.log('FAILED')
      console.error(`\n❌ ${file}:\n${err.message}\n`)
      process.exit(1)
    }
  }

  // Verify: list the public tables that now exist.
  const rows = await runSql(`
    select table_name
    from information_schema.tables
    where table_schema = 'public' and table_type = 'BASE TABLE'
    order by table_name;
  `)
  const tables = (rows || []).map((r) => r.table_name)
  console.log(`\n✅ Done. ${tables.length} table(s) in public schema:`)
  console.log('   ' + tables.join(', '))
}

main().catch((err) => {
  console.error('❌ ' + err.message)
  process.exit(1)
})
