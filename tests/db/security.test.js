// Cross-organization isolation, customer boundaries, contractor scope and privileged-path checks.
import { test, after } from 'node:test';
import assert from 'node:assert/strict';
import { as, end, WS, ORG, sosId } from './helpers.js';

after(end);

const customerTables = ['organizations', 'workspaces', 'requirements', 'tasks', 'approvals', 'attachments'];
const studioOnly = ['task_dependencies', 'task_code_refs', 'evidence', 'releases', 'knowledge_records', 'knowledge_revisions',
  'ai_agents', 'prompt_templates', 'assignments', 'assignment_results', 'ai_conversations', 'ai_messages',
  'ai_action_proposals', 'ai_usage_events', 'ai_budgets', 'audit_log', 'outbox_events', 'studio_members',
  'epics', 'task_standards', 'acceptance_criteria', 'defects', 'requirement_trace'];

test('signed-out visitors read nothing', async () => {
  await as(null, async (q) => {
    for (const t of [...customerTables, ...studioOnly, 'profiles']) {
      const r = await q.savepoint(`select count(*)::int n from ${t}`);
      assert.ok(!r.ok || r.rows[0].n === 0, `anon read ${t}`);
    }
  }, { anon: true });
});

test('a customer reads nothing that belongs to another organization', async () => {
  await as('ridgelineOwner', async (q) => {
    assert.equal((await q(`select * from organizations where id = $1`, [ORG.other])).length, 0);
    assert.equal((await q(`select * from workspaces where id = $1`, [WS.other])).length, 0);
    assert.equal((await q(`select * from requirements where workspace_id = $1`, [WS.other])).length, 0);
    assert.equal((await q(`select * from tasks where workspace_id = $1`, [WS.other])).length, 0);
  });
});

test('a customer sees only published rows of their own engagement', async () => {
  await as('ridgelineOwner', async (q) => {
    const reqs = await q(`select ref from requirements order by ref`);
    assert.deepEqual(reqs.map(r => r.ref), ['RQ-001']);
    const tasks = await q(`select ref from tasks order by ref`);
    assert.deepEqual(tasks.map(r => r.ref), ['T-001']);
  });
});

test('customers never see internal products or any studio-only table', async () => {
  const sos = await sosId();
  await as('ridgelineOwner', async (q) => {
    assert.equal((await q(`select * from workspaces where id = $1`, [sos])).length, 0);
    assert.equal((await q(`select * from tasks where workspace_id = $1`, [sos])).length, 0);
    for (const t of studioOnly) {
      const r = await q.savepoint(`select count(*)::int n from ${t}`);
      assert.ok(!r.ok || r.rows[0].n === 0, `customer read ${t}`);
    }
  });
});

test('a customer cannot write, update or delete studio records, in any organization', async () => {
  await as('ridgelineOwner', async (q) => {
    const ins = await q.savepoint(`insert into tasks (workspace_id, ref, title) values ($1, 'X-1', 'sneaky')`, [WS.ridge]);
    assert.equal(ins.ok, false, 'insert task into own engagement');
    const ins2 = await q.savepoint(`insert into requirements (workspace_id, ref, title) values ($1, 'X-1', 'sneaky')`, [WS.other]);
    assert.equal(ins2.ok, false, 'insert requirement into other org');
    const up = await q.savepoint(`update tasks set title = 'changed' where workspace_id = $1`, [WS.other]);
    assert.ok(!up.ok || up.count === 0, 'update other org tasks');
    const up2 = await q.savepoint(`update tasks set title = 'changed' where workspace_id = $1`, [WS.ridge]);
    assert.ok(!up2.ok || up2.count === 0, 'update own published task');
    const del = await q.savepoint(`delete from requirements where workspace_id = $1`, [WS.other]);
    assert.ok(!del.ok || del.count === 0, 'delete other org requirements');
    const del2 = await q.savepoint(`delete from organizations where id = $1`, [ORG.ridge]);
    assert.ok(!del2.ok || del2.count === 0, 'delete own organization');
    const member = await q.savepoint(`insert into organization_members (organization_id, user_id, role) values ($1, $2, 'customer_owner')`, [ORG.other, '00000000-0000-4000-8000-000000000004']);
    assert.equal(member.ok, false, 'join another organization');
  });
});

test('a contractor sees only the workspaces they are assigned to', async () => {
  const sos = await sosId();
  await as('contractor', async (q) => {
    const ws = await q(`select key from workspaces order by key`);
    assert.deepEqual(ws.map(r => r.key), ['RIDGE']);
    assert.equal((await q(`select * from tasks where workspace_id = $1`, [sos])).length, 0);
    assert.equal((await q(`select * from tasks where workspace_id = $1`, [WS.other])).length, 0);
    assert.equal((await q(`select * from tasks where workspace_id = $1`, [WS.ridge])).length, 2, 'sees internal tasks of assigned engagement');
    assert.equal((await q(`select * from knowledge_records`)).length, 0, 'no confidential studio knowledge');
    assert.equal((await q(`select * from organizations`)).length, 0, 'no customer directory');
    const w = await q.savepoint(`insert into tasks (workspace_id, ref, title) values ($1, 'C-1', 'not mine')`, [WS.other]);
    assert.equal(w.ok, false);
  });
});

test('cross-workspace links are impossible, even for the founder', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const [a] = await q(`select id from tasks where workspace_id = $1 limit 1`, [sos]);
    const [b] = await q(`select id from tasks where workspace_id = $1 limit 1`, [WS.ridge]);
    const dep = await q.savepoint(`insert into task_dependencies (workspace_id, task_id, depends_on_id) values ($1, $2, $3)`, [sos, a.id, b.id]);
    assert.equal(dep.ok, false, 'dependency across workspaces');
    const [req] = await q(`select id from requirements where workspace_id = $1 limit 1`, [WS.other]);
    const link = await q.savepoint(`insert into task_requirements (workspace_id, task_id, requirement_id) values ($1, $2, $3)`, [sos, a.id, req.id]);
    assert.equal(link.ok, false, 'requirement from another workspace');
    const bad = await q.savepoint(`insert into workspaces (kind, key, name) values ('engagement', 'NOORG', 'x')`);
    assert.equal(bad.ok, false, 'engagement without organization');
    const bad2 = await q.savepoint(`insert into workspaces (kind, organization_id, key, name) values ('product', $1, 'PRORG', 'x')`, [ORG.ridge]);
    assert.equal(bad2.ok, false, 'product tied to a customer');
  });
});

test('application users cannot touch the audit log or outbox directly', async () => {
  await as('founder', async (q) => {
    for (const sql of [
      `insert into audit_log (table_name, action) values ('x', 'INSERT')`,
      `update audit_log set table_name = 'x'`,
      `delete from audit_log`,
      `insert into outbox_events (event_type, idempotency_key) values ('x', 'k')`,
      `delete from outbox_events`,
    ]) {
      const r = await q.savepoint(sql);
      assert.ok(!r.ok || r.count === 0, sql);
    }
  });
});

test('no security definer function is callable by anonymous visitors to read data', async () => {
  await as(null, async (q) => {
    const r = await q.savepoint(`select is_staff() as s, can_work_in('00000000-0000-4000-8000-0000000000b1') as c`);
    assert.ok(!r.ok || (r.rows[0].s === false && r.rows[0].c === false));
  }, { anon: true });
});
