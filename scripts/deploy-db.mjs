#!/usr/bin/env node
// Applies Studio OS to a hosted Postgres (Supabase), then proves the security model holds there.
//
//   DATABASE_URL       session-pooler connection string (secret; supplied by CI, never printed)
//   DATABASE_CA_CERT   the provider's CA certificate, PEM (public). Required for any non-local host.
//   FOUNDER_EMAIL      optional: links that existing Supabase Auth user as the founder
//
// Steps: migrations (checksum ledger: an applied migration that changed aborts the run), the Studio OS
// product bootstrap (once), founder provisioning, then verification. Verification runs inside a
// transaction that is always rolled back, so it leaves nothing behind.

import { readFileSync, readdirSync } from 'node:fs';
import { createHash, randomUUID } from 'node:crypto';
import { join, dirname } from 'node:path';
import { fileURLToPath } from 'node:url';
import pg from 'pg';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const url = process.env.DATABASE_URL;
if (!url) { console.error('DATABASE_URL is not set'); process.exit(1); }
const host = new URL(url).hostname;
const local = ['localhost', '127.0.0.1', '::1'].includes(host);
const ca = process.env.DATABASE_CA_CERT?.replace(/\\n/g, '\n').trim();
if (!local && !ca) { console.error('DATABASE_CA_CERT is required for a hosted database (TLS is verified, never skipped)'); process.exit(1); }

const client = new pg.Client({ connectionString: url.replace(/[?&]sslmode=[^&]*/, ''), ssl: ca ? { ca, rejectUnauthorized: true } : undefined });
const sha = (s) => createHash('sha256').update(s).digest('hex');
const log = (...a) => console.log(...a);
let failures = 0;
const check = (ok, label, detail = '') => { log(`${ok ? 'PASS' : 'FAIL'} ${label}${detail ? ` (${detail})` : ''}`); if (!ok) failures += 1; };

await client.connect();
const one = async (sql, p = []) => (await client.query(sql, p)).rows[0];

// ---------- Preflight: this must be a Supabase-shaped database ----------
const pre = await one(`select to_regclass('auth.users') is not null users, exists (select 1 from pg_roles where rolname = 'authenticated') authn,
  to_regclass('public.studio_settings') is not null has_app, to_regclass('ops.migrations') is not null has_ledger, current_setting('server_version') ver`);
if (!pre.users || !pre.authn) { console.error('This database has no auth.users or authenticated role. Is it a Supabase project?'); process.exit(1); }
if (pre.has_app && !pre.has_ledger) { console.error('Studio OS tables exist but there is no migration ledger. Refusing to guess what was applied.'); process.exit(1); }
log(`Connected over ${ca ? 'verified TLS' : 'local socket'} · Postgres ${pre.ver}`);

// ---------- Migrations ----------
await client.query(`create schema if not exists ops;
  revoke all on schema ops from public;
  do $$ begin execute 'revoke all on schema ops from anon, authenticated'; exception when undefined_object then null; end $$;
  create table if not exists ops.migrations (name text primary key, sha256 text not null, applied_at timestamptz not null default now());`);
const applied = new Map((await client.query(`select name, sha256 from ops.migrations`)).rows.map(r => [r.name, r.sha256]));
const dir = join(root, 'supabase/migrations');
for (const f of readdirSync(dir).filter(f => f.endsWith('.sql')).sort()) {
  const sql = readFileSync(join(dir, f), 'utf8');
  const name = `migrations/${f}`;
  if (applied.has(name)) {
    if (applied.get(name) !== sha(sql)) { console.error(`${name} changed after it was applied. Add a new migration instead.`); process.exit(1); }
    continue;
  }
  await client.query('begin');
  try {
    await client.query(sql);
    await client.query(`insert into ops.migrations (name, sha256) values ($1, $2)`, [name, sha(sql)]);
    await client.query('commit');
    log(`applied ${name}`);
  } catch (e) { await client.query('rollback'); console.error(`${name} failed: ${e.message}`); process.exit(1); }
}

// ---------- Product bootstrap (once) ----------
const boot = 'bootstrap/product.sql';
if (!applied.has(boot) && !(await one(`select 1 x from workspaces where key = 'SOS'`))) {
  const sql = readFileSync(join(root, 'supabase', boot), 'utf8');
  await client.query('begin');
  try {
    await client.query(sql);
    await client.query(`insert into ops.migrations (name, sha256) values ($1, $2)`, [boot, sha(sql)]);
    await client.query('commit');
    log(`imported ${boot}`);
  } catch (e) { await client.query('rollback'); console.error(`${boot} failed: ${e.message}`); process.exit(1); }
}

// ---------- Product workspaces (every run) ----------
// Idempotent: creates what's missing and moves existing tasks forward to match the plan; never touches a task the
// founder has accepted, released or deferred, and never edits verified evidence (both enforced in the SQL and by triggers).
for (const product of ['bootstrap/missionform.sql']) {
  const sql = readFileSync(join(root, 'supabase', product), 'utf8');
  await client.query('begin');
  try {
    await client.query(sql);
    await client.query('commit');
    log(`synced ${product}`);
  } catch (e) { await client.query('rollback'); console.error(`${product} failed: ${e.message}`); process.exit(1); }
}

// ---------- Founder provisioning ----------
const email = process.env.FOUNDER_EMAIL?.trim().toLowerCase();
let founderId = (await one(`select user_id from studio_members where role = 'founder' and active limit 1`))?.user_id ?? null;
if (email) {
  const users = (await client.query(`select id, email_confirmed_at from auth.users where lower(email) = $1`, [email])).rows;
  if (users.length !== 1) { console.error('No single Supabase Auth user has that email. Create the user in Supabase first.'); process.exit(1); }
  if (!users[0].email_confirmed_at) { console.error('That user’s email is not confirmed. Create the user with "Auto Confirm User" on.'); process.exit(1); }
  if (founderId && founderId !== users[0].id) { console.error('A different founder is already provisioned. Change that deliberately, not from a deploy.'); process.exit(1); }
  await client.query('begin');
  await client.query(`insert into profiles (id, email, display_name) values ($1, $2, split_part($2, '@', 1)) on conflict (id) do update set email = excluded.email`, [users[0].id, email]);
  await client.query(`insert into studio_members (user_id, role) values ($1, 'founder') on conflict (user_id) do update set role = 'founder', active = true`, [users[0].id]);
  await client.query('commit');
  founderId = users[0].id;
  log('founder provisioned');
}

// ---------- Verification (rolled back) ----------
await client.query('begin');
try {
  const tables = (await client.query(`select c.relname, c.relrowsecurity rls, (select count(*) from pg_policies p where p.schemaname = 'public' and p.tablename = c.relname)::int policies
    from pg_class c join pg_namespace n on n.oid = c.relnamespace where n.nspname = 'public' and c.relkind = 'r' order by 1`)).rows;
  const noRls = tables.filter(t => !t.rls).map(t => t.relname);
  check(noRls.length === 0, `row-level security on all ${tables.length} public tables`, noRls.join(', '));
  const noPolicy = tables.filter(t => t.rls && t.policies === 0).map(t => t.relname);
  log(`  info: ${noPolicy.length} tables have RLS with no policy (closed to everyone but privileged roles)${noPolicy.length ? ': ' + noPolicy.join(', ') : ''}`);

  const as = async (role, claims) => {
    await client.query(`set local role ${role}`);
    await client.query(`select set_config('request.jwt.claims', $1, true)`, [JSON.stringify(claims)]);
  };
  const visible = async () => {
    const seen = [];
    for (const t of tables) {
      await client.query('savepoint v');
      try { const r = await one(`select count(*)::int n from public.${t.relname}`); if (r.n > 0 && t.relname !== 'studio_settings') seen.push(`${t.relname}:${r.n}`); await client.query('release savepoint v'); }
      catch { await client.query('rollback to savepoint v'); }
    }
    return seen;
  };

  await as('anon', { role: 'anon' });
  let seen = await visible();
  check(seen.length === 0, 'signed-out visitors (anon) read nothing', seen.join(', '));
  await client.query('reset role');

  await as('authenticated', { sub: randomUUID(), role: 'authenticated', aal: 'aal2' });
  seen = await visible();
  check(seen.length === 0, 'a signed-in stranger with no membership reads nothing', seen.join(', '));
  await client.query('savepoint w');
  const wrote = await client.query(`insert into organizations (name) values ('should fail')`).then(() => true, () => false);
  await client.query('rollback to savepoint w');
  check(!wrote, 'a stranger cannot create organizations');
  await client.query('reset role');

  // Two customers in two organizations must not see or change each other's records.
  const [a, b] = [randomUUID(), randomUUID()];
  for (const [id, tag] of [[a, 'a'], [b, 'b']]) {
    await client.query(`insert into auth.users (id, email, aud, role) values ($1, $2, 'authenticated', 'authenticated')`, [id, `verify-${tag}-${id.slice(0, 8)}@example.invalid`]);
    await client.query(`insert into profiles (id, email) values ($1, $2)`, [id, `verify-${tag}@example.invalid`]);
  }
  const orgA = (await one(`insert into organizations (name, is_demo) values ('Verify A', true) returning id`)).id;
  const orgB = (await one(`insert into organizations (name, is_demo) values ('Verify B', true) returning id`)).id;
  await client.query(`insert into organization_members values ($1, $2, 'customer_owner'), ($3, $4, 'customer_owner')`, [orgA, a, orgB, b]);
  const wsB = (await one(`insert into workspaces (kind, organization_id, key, name, is_demo) values ('engagement', $1, $2, 'Verify B', true) returning id`, [orgB, 'VB' + Math.floor(Math.random() * 1e6)])).id;

  await as('authenticated', { sub: a, role: 'authenticated', aal: 'aal1' });
  const orgs = (await client.query(`select id from organizations`)).rows.map(r => r.id);
  check(orgs.includes(orgA) && !orgs.includes(orgB), 'customer A sees their organization and not B’s');
  const upd = await client.query(`update organizations set name = 'hijack' where id = $1`, [orgB]);
  check(upd.rowCount === 0, 'customer A cannot change B’s organization');
  const del = await client.query(`delete from organizations where id = $1`, [orgB]);
  check(del.rowCount === 0, 'customer A cannot delete B’s organization');
  await client.query('savepoint t');
  const ins = await client.query(`insert into tasks (workspace_id, ref, title) values ($1, 'X-1', 'should fail')`, [wsB]).then(() => true, () => false);
  await client.query('rollback to savepoint t');
  check(!ins, 'customer A cannot write into B’s workspace');
  const internal = await one(`select count(*)::int n from workspaces where kind = 'product'`);
  check(internal.n === 0, 'customers never see internal products');
  await client.query('reset role');

  if (founderId) {
    await as('authenticated', { sub: founderId, role: 'authenticated', aal: 'aal2' });
    const r = await one(`select (select count(*) from tasks t join workspaces w on w.id = t.workspace_id where w.key = 'SOS')::int tasks,
      (select count(*) from requirements)::int reqs, current_studio_role()::text role`);
    check(r.role === 'founder' && r.tasks > 0, 'the founder sees the Studio OS backlog', `${r.tasks} tasks, ${r.reqs} requirement lines`);
    await client.query('reset role');
  } else log('  info: no founder provisioned yet');
} finally {
  await client.query('rollback');
}
await client.end();
log(failures ? `\n${failures} check(s) failed` : '\nAll checks passed');
process.exit(failures ? 1 : 0);
