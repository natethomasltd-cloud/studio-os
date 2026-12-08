// Product workspaces (MissionForm, MF) load on every deploy. Loading must be repeatable, move work forward to match
// the plan, and never undo a decision the founder made in the app. Runs as the deploy does (database owner), rolled back.
import { test, after } from 'node:test';
import assert from 'node:assert/strict';
import { readFileSync } from 'node:fs';
import pg from 'pg';
import { DB_URL, as } from './helpers.js';

const SQL = readFileSync(new URL('../../supabase/bootstrap/missionform.sql', import.meta.url), 'utf8');
const pool = new pg.Pool({ connectionString: DB_URL, max: 2 });
after(() => pool.end());

async function owner(fn) {
  const c = await pool.connect();
  try { await c.query('begin'); return await fn(async (s, p) => (await c.query(s, p)).rows); }
  finally { await c.query('rollback'); c.release(); }
}
const counts = (q) => q(`select (select count(*) from tasks t join workspaces w on w.id = t.workspace_id where w.key = 'MF')::int as tasks,
  (select count(*) from acceptance_criteria a join workspaces w on w.id = a.workspace_id where w.key = 'MF')::int as criteria,
  (select count(*) from evidence e join workspaces w on w.id = e.workspace_id where w.key = 'MF')::int as evidence,
  (select count(*) from task_dependencies d join workspaces w on w.id = d.workspace_id where w.key = 'MF')::int as deps`);
const task = async (q, ref) => (await q(`select t.status::text, t.title from tasks t join workspaces w on w.id = t.workspace_id where w.key = 'MF' and t.ref = $1`, [ref]))[0];

test('loading the MissionForm workspace again changes nothing', () => owner(async (q) => {
  const first = await counts(q);
  assert.ok(first[0].tasks > 30, 'the workspace is loaded by the reset');
  await q(SQL);
  assert.deepEqual(await counts(q), first);
}));

test('a task behind the plan moves forward; one ahead of it stays put', () => owner(async (q) => {
  await q(`update tasks set status = 'backlog' where ref = 'MF-014' and workspace_id = (select id from workspaces where key = 'MF')`);
  await q(`update tasks set status = 'testing' where ref = 'MF-012' and workspace_id = (select id from workspaces where key = 'MF')`);
  await q(SQL);
  assert.equal((await task(q, 'MF-014')).status, 'review');
  assert.equal((await task(q, 'MF-012')).status, 'testing');
}));

test('the plan never touches a task the founder accepted, released or deferred', () => owner(async (q) => {
  // Reaching these states legitimately needs verified evidence and the founder's MFA acceptance; here we only need
  // the end state, so the status guards are bypassed inside this rolled-back transaction.
  await q(`set local session_replication_role = replica`);
  for (const [ref, s] of [['MF-001', 'accepted'], ['MF-002', 'released'], ['MF-020', 'deferred']])
    await q(`update tasks set status = $2::task_status, title = 'Founder wording' where ref = $1 and workspace_id = (select id from workspaces where key = 'MF')`, [ref, s]);
  await q(`set local session_replication_role = origin`);
  await q(SQL);
  assert.deepEqual(await task(q, 'MF-001'), { status: 'accepted', title: 'Founder wording' });
  assert.deepEqual(await task(q, 'MF-002'), { status: 'released', title: 'Founder wording' });
  assert.deepEqual(await task(q, 'MF-020'), { status: 'deferred', title: 'Founder wording' });
}));

test('loading never verifies agent evidence', () => owner(async (q) => {
  const [{ n }] = await q(`select count(*)::int n from evidence e join workspaces w on w.id = e.workspace_id
    where w.key = 'MF' and e.submitted_via = 'agent_manual' and e.verified_at is not null`);
  assert.equal(n, 0);
}));

test('the founder sees the MissionForm workspace; customers never do', async () => {
  const n = (q) => q(`select count(*)::int n from tasks t join workspaces w on w.id = t.workspace_id where w.key = 'MF'`);
  await as('founder', async (q) => assert.ok((await n(q))[0].n > 30), { aal: 'aal2' });
  await as('ridgelineOwner', async (q) => assert.equal((await n(q))[0].n, 0));
});
