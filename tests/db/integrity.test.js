// Status rules, approvals, immutability, idempotency, redaction and the Available Time recommender.
import { test, after } from 'node:test';
import assert from 'node:assert/strict';
import { as, end, USERS, sosId } from './helpers.js';

after(end);

async function newTask(q, ws, extra = {}) {
  const [t] = await q(
    `insert into tasks (workspace_id, ref, title, security_critical) values ($1, $2, 'test task', $3) returning id`,
    [ws, 'TST-' + Math.random().toString(36).slice(2, 8), extra.security ?? false]);
  return t.id;
}

test('completion takes verified evidence and founder acceptance, not claims', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const id = await newTask(q, sos);
    let r = await q.savepoint(`update tasks set status = 'accepted' where id = $1`, [id]);
    assert.equal(r.ok, false); assert.match(r.error, /verified evidence/);

    const [ev] = await q(`insert into evidence (workspace_id, task_id, kind, summary, submitted_via) values ($1, $2, 'agent_result', 'agent says done', 'agent_manual') returning id`, [sos, id]);
    r = await q.savepoint(`update tasks set status = 'accepted' where id = $1`, [id]);
    assert.equal(r.ok, false, 'unverified agent claim is not enough');

    await q(`update evidence set verified_at = now() where id = $1`, [ev.id]);
    r = await q.savepoint(`update tasks set status = 'accepted' where id = $1`, [id]);
    assert.equal(r.ok, false); assert.match(r.error, /founder acceptance/);

    const noMfa = await q.savepoint(`insert into approvals (workspace_id, kind, subject_type, subject_id, decision, approver_id, authority) values ($1, 'founder_acceptance', 'task', $2, 'approved', $3, 'founder')`, [sos, id, USERS.founder]);
    assert.equal(noMfa.ok, false, 'founder acceptance without MFA'); assert.match(noMfa.error, /MFA/);
  });

  await as('founder', async (q) => {
    const id = await newTask(q, sos);
    await q(`insert into evidence (workspace_id, task_id, kind, summary, verified_at) values ($1, $2, 'test_run', 'tests pass', now())`, [sos, id]);
    await q(`insert into approvals (workspace_id, kind, subject_type, subject_id, decision, approver_id, authority) values ($1, 'founder_acceptance', 'task', $2, 'approved', $3, 'x')`, [sos, id, USERS.founder]);
    const r = await q.savepoint(`update tasks set status = 'accepted' where id = $1`, [id]);
    assert.equal(r.ok, true, r.error);
    const [a] = await q(`select approver_id, authority from approvals where subject_id = $1`, [id]);
    assert.equal(a.approver_id, USERS.founder); assert.equal(a.authority, 'founder', 'authority is stamped from the real role');

    const rel = await q.savepoint(`update tasks set status = 'released' where id = $1`, [id]);
    assert.equal(rel.ok, false, 'released needs a released release');
  }, { aal: 'aal2' });
});

test('only the founder gives founder acceptance, and an approval names its real approver', async () => {
  const sos = await sosId();
  await as('admin', async (q) => {
    const id = await newTask(q, sos);
    const r = await q.savepoint(`insert into approvals (workspace_id, kind, subject_type, subject_id, decision, approver_id, authority) values ($1, 'founder_acceptance', 'task', $2, 'approved', $3, 'founder')`, [sos, id, USERS.founder]);
    assert.equal(r.ok, false);
    const [d] = await q(`insert into approvals (workspace_id, kind, subject_type, subject_id, decision, approver_id, authority) values ($1, 'design', 'task', $2, 'approved', $3, 'founder') returning approver_id, authority`, [sos, id, USERS.founder]);
    assert.equal(d.approver_id, USERS.admin, 'approver cannot be spoofed');
    assert.equal(d.authority, 'studio_admin');
  }, { aal: 'aal2' });
});

test('approvals are append-only', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const id = await newTask(q, sos);
    const [a] = await q(`insert into approvals (workspace_id, kind, subject_type, subject_id, decision, approver_id, authority) values ($1, 'design', 'task', $2, 'approved', $3, 'x') returning id`, [sos, id, USERS.founder]);
    const up = await q.savepoint(`update approvals set decision = 'rejected' where id = $1`, [a.id]);
    assert.equal(up.ok, false);
    const del = await q.savepoint(`delete from approvals where id = $1`, [a.id]);
    assert.equal(del.ok, false);
  });
});

test('a release is released only after its deployment is verified', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const r = await q.savepoint(`insert into releases (workspace_id, version, name, status, released_at) values ($1, '9.9.9', 'x', 'released', now())`, [sos]);
    assert.equal(r.ok, false);
    const ok = await q.savepoint(`insert into releases (workspace_id, version, name, status, released_at, deployment_verified_by, deployment_verified_at) values ($1, '9.9.8', 'x', 'released', now(), $2, now())`, [sos, USERS.founder]);
    assert.equal(ok.ok, true, ok.error);
  });
});

test('security-critical work cannot be deferred; blocked work needs a reason', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const id = await newTask(q, sos, { security: true });
    assert.equal((await q.savepoint(`update tasks set status = 'deferred' where id = $1`, [id])).ok, false);
    assert.equal((await q.savepoint(`update tasks set status = 'blocked' where id = $1`, [id])).ok, false);
    assert.equal((await q.savepoint(`update tasks set status = 'blocked', blocked_reason = 'waiting on accounts' where id = $1`, [id])).ok, true);
  });
});

test('dependency cycles are rejected', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const a = await newTask(q, sos), b = await newTask(q, sos), c = await newTask(q, sos);
    await q(`insert into task_dependencies values ($1, $2, $3), ($1, $3, $4)`, [sos, a, b, c]);
    const r = await q.savepoint(`insert into task_dependencies values ($1, $2, $3)`, [sos, c, a]);
    assert.equal(r.ok, false); assert.match(r.error, /cycle/);
  });
});

test('verified evidence cannot be edited, and contractors cannot verify', async () => {
  await as('contractor', async (q) => {
    const [t] = await q(`select id, workspace_id from tasks where ref = 'T-001' and workspace_id = '00000000-0000-4000-8000-0000000000b1'`);
    const r = await q.savepoint(`insert into evidence (workspace_id, task_id, kind, summary, verified_at) values ($1, $2, 'note', 'self-verified', now())`, [t.workspace_id, t.id]);
    assert.equal(r.ok, false);
  });
  const sos = await sosId();
  await as('founder', async (q) => {
    const id = await newTask(q, sos);
    const [e] = await q(`insert into evidence (workspace_id, task_id, kind, summary, verified_at) values ($1, $2, 'note', 'ok', now()) returning id, verified_by`, [sos, id]);
    assert.equal(e.verified_by, USERS.founder);
    assert.equal((await q.savepoint(`update evidence set summary = 'rewritten' where id = $1`, [e.id])).ok, false);
  });
});

test('knowledge revisions are immutable, versioned, and approved only by founder or admin', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const [rec] = await q(`insert into knowledge_records (workspace_id, category, title) values ($1, 'architecture_standard', 'Test standard') returning id`, [sos]);
    const [v1] = await q(`insert into knowledge_revisions (record_id, body, origin, status) values ($1, 'v1', 'founder', 'approved') returning id, revision, content_hash`, [rec.id]);
    assert.equal(v1.revision, 1); assert.equal(v1.content_hash.length, 64);
    const [v2] = await q(`insert into knowledge_revisions (record_id, body, origin) values ($1, 'v2 drafted by AI', 'ai_generated') returning id, revision, status`, [rec.id]);
    assert.equal(v2.revision, 2); assert.equal(v2.status, 'draft');
    assert.equal((await q.savepoint(`update knowledge_revisions set body = 'tampered' where id = $1`, [v1.id])).ok, false);
    await q(`update knowledge_revisions set status = 'approved' where id = $1`, [v2.id]);
    const rows = await q(`select revision, status from knowledge_revisions where record_id = $1 order by revision`, [rec.id]);
    assert.deepEqual(rows.map(r => r.status), ['superseded', 'approved']);
    const [cur] = await q(`select body from knowledge_current where id = $1`, [rec.id]);
    assert.equal(cur.body, 'v2 drafted by AI');
    assert.equal((await q.savepoint(`delete from knowledge_revisions where id = $1`, [v1.id])).ok, false);
  });
});

test('restricted knowledge is founder and admin only', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    await q(`insert into knowledge_records (workspace_id, category, title, sensitivity) values ($1, 'strategy', 'Restricted test', 'restricted')`, [sos]);
    assert.equal((await q(`select * from knowledge_records where title = 'Restricted test'`)).length, 1);
  });
});

test('assignments are frozen; a pasted agent result becomes unverified evidence and never completes the task', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const id = await newTask(q, sos);
    const [agent] = await q(`select id from ai_agents where name = 'Claude Code'`);
    const [a] = await q(`insert into assignments (workspace_id, task_id, agent_id, body, context_manifest, content_hash, version) values ($1, $2, $3, 'do the thing', '[]', 'x', 0) returning id, version, content_hash`, [sos, id, agent.id]);
    assert.equal(a.version, 1); assert.equal(a.content_hash.length, 64);
    assert.equal((await q.savepoint(`update assignments set body = 'changed' where id = $1`, [a.id])).ok, false);
    await q(`insert into assignment_results (assignment_id, body) values ($1, 'All done, tests pass!')`, [a.id]);
    const [ev] = await q(`select kind, verified_at, submitted_via from evidence where assignment_id = $1`, [a.id]);
    assert.equal(ev.kind, 'agent_result'); assert.equal(ev.verified_at, null); assert.equal(ev.submitted_via, 'agent_manual');
    const [t] = await q(`select status from tasks where id = $1`, [id]);
    assert.equal(t.status, 'backlog');
  });
});

test('AI action proposals cannot be approved or executed without an approval record', async () => {
  await as('founder', async (q) => {
    const [agent] = await q(`select id from ai_agents where name = 'OVERWATCH'`);
    const r = await q.savepoint(`insert into ai_action_proposals (proposed_by_agent_id, action_type, payload, status) values ($1, 'production_release', '{}', 'executed')`, [agent.id]);
    assert.equal(r.ok, false);
  });
});

test('events are emitted once per idempotency key', async () => {
  await as('founder', async (q) => {
    await q(`select emit_event('task.accepted', null, '{}', 'test-key-1')`);
    await q(`select emit_event('task.accepted', null, '{}', 'test-key-1')`);
    const [n] = await q(`select count(*)::int n from outbox_events where idempotency_key = 'test-key-1'`);
    assert.equal(n.n, 1);
  });
});

test('audit log records the actor and redacts secrets', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const [r] = await q(`select redact_jsonb('{"name":"x","api_key":"sk-123","nested":{"password":"p","ok":1}}'::jsonb) j`);
    assert.equal(r.j.api_key, '[redacted]'); assert.equal(r.j.nested.password, '[redacted]'); assert.equal(r.j.nested.ok, 1);
    const id = await newTask(q, sos);
    const [log] = await q(`select actor, action from audit_log where table_name = 'tasks' and row_id = $1`, [id]);
    assert.equal(log.actor, USERS.founder); assert.equal(log.action, 'INSERT');
  });
});

test('Available Time recommends only ready, unblocked work that fits the founder\'s time', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const recs = await q(`select * from recommend_tasks($1, 30)`, [sos]);
    assert.ok(recs.length > 0, 'something fits in 30 minutes');
    for (const r of recs) {
      assert.ok(r.est_founder_minutes <= 30);
      assert.notEqual(r.status, 'blocked');
    }
    const refs = recs.map(r => r.ref);
    assert.ok(!refs.includes('S1-17'), 'blocked task not offered');
    assert.ok(!refs.includes('S1-08'), 'task waiting on a blocked dependency not offered');
    const big = (await q(`select ref from recommend_tasks($1, 240, 50)`, [sos])).map(r => r.ref);
    assert.ok(!big.includes('S1-19'), 'walkthrough waits on its dependencies');
  });
});

test('provisional estimates fill only empty estimates on executable work, are flagged, and only founder or admin can propose', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const [rel] = await q(`select id from releases where workspace_id = $1 and version = '0.2.0'`, [sos]);
    const [fresh] = await q(`insert into tasks (workspace_id, ref, title, target_release_id) values ($1, 'EST-1', 'needs an estimate', $2) returning id`, [sos, rel.id]);
    const [before] = await q(`select est_founder_minutes f from tasks where workspace_id = $1 and ref = 'S1-12'`, [sos]);
    const [{ n }] = await q(`select propose_estimates($1) n`, [sos]);
    assert.ok(n >= 1, `estimated ${n}`);
    const [t] = await q(`select est_founder_minutes f, estimate_provisional p from tasks where id = $1`, [fresh.id]);
    assert.ok(t.f > 0); assert.equal(t.p, true);
    const [after] = await q(`select est_founder_minutes f, estimate_provisional p from tasks where workspace_id = $1 and ref = 'S1-12'`, [sos]);
    assert.equal(after.f, before.f, 'existing estimate untouched'); assert.equal(after.p, false);
    const [drafts] = await q(`select count(*)::int n from tasks where workspace_id = $1 and needs_refinement and estimate_provisional`, [sos]);
    assert.equal(drafts.n, 0, 'drafts are not estimated');
  });
  await as('contractor', async (q) => {
    const r = await q.savepoint(`select propose_estimates($1)`, [sos]);
    assert.equal(r.ok, false);
  });
});

test('standards and context are never filed as deliverables; drafts cannot start or be recommended', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const id = await newTask(q, sos);
    const [std] = await q(`select id from requirements where workspace_id = $1 and requirement_type = 'standard' limit 1`, [sos]);
    const [ctx] = await q(`select id from requirements where workspace_id = $1 and requirement_type = 'context' limit 1`, [sos]);
    assert.equal((await q.savepoint(`insert into task_requirements values ($1, $2, $3)`, [sos, id, std.id])).ok, false, 'standard as deliverable');
    assert.equal((await q.savepoint(`insert into task_requirements values ($1, $2, $3)`, [sos, id, ctx.id])).ok, false, 'context as deliverable');
    assert.equal((await q.savepoint(`insert into task_standards values ($1, $2, $3)`, [sos, id, std.id])).ok, true, 'standard governs a task');
    const [draft] = await q(`select id, ref from tasks where workspace_id = $1 and needs_refinement limit 1`, [sos]);
    const r = await q.savepoint(`update tasks set status = 'in_development' where id = $1`, [draft.id]);
    assert.equal(r.ok, false); assert.match(r.error, /Refine it/);
    const [rec] = await q(`select count(*)::int n from recommend_tasks($1, 1440, 500) rt join tasks t on t.id = rt.task_id where t.needs_refinement`, [sos]);
    assert.equal(rec.n, 0);
    const [{ n }] = await q(`select count(*)::int n from requirement_trace where workspace_id = $1 and requirement_type = 'requirement' and tasks = 0`, [sos]);
    assert.equal(n, 0, 'every requirement traces to a task');
  });
});

test('acceptance needs every criterion met, and a criterion is met only against verified evidence on the same task', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const id = await newTask(q, sos), other = await newTask(q, sos);
    const [c1] = await q(`insert into acceptance_criteria (workspace_id, task_id, position, statement) values ($1, $2, 1, 'it works') returning id`, [sos, id]);
    const [unver] = await q(`insert into evidence (workspace_id, task_id, kind, summary) values ($1, $2, 'note', 'claimed') returning id`, [sos, id]);
    const [elsewhere] = await q(`insert into evidence (workspace_id, task_id, kind, summary, verified_at) values ($1, $2, 'note', 'other task', now()) returning id`, [sos, other]);
    assert.equal((await q.savepoint(`update acceptance_criteria set status = 'met', evidence_id = $2 where id = $1`, [c1.id, unver.id])).ok, false, 'unverified evidence');
    assert.equal((await q.savepoint(`update acceptance_criteria set status = 'met', evidence_id = $2 where id = $1`, [c1.id, elsewhere.id])).ok, false, 'evidence from another task');
    const [ok] = await q(`insert into evidence (workspace_id, task_id, kind, summary, verified_at) values ($1, $2, 'test_run', 'passes', now()) returning id`, [sos, id]);
    await q(`insert into approvals (workspace_id, kind, subject_type, subject_id, decision, approver_id, authority) values ($1, 'founder_acceptance', 'task', $2, 'approved', $3, 'founder')`, [sos, id, USERS.founder]);
    const blocked = await q.savepoint(`update tasks set status = 'accepted' where id = $1`, [id]);
    assert.equal(blocked.ok, false); assert.match(blocked.error, /criteria not yet met/);
    await q(`update acceptance_criteria set status = 'met', evidence_id = $2 where id = $1`, [c1.id, ok.id]);
    const [c] = await q(`select decided_by from acceptance_criteria where id = $1`, [c1.id]);
    assert.equal(c.decided_by, USERS.founder);
    assert.equal((await q.savepoint(`update tasks set status = 'accepted' where id = $1`, [id])).ok, true);
  }, { aal: 'aal2' });
});

test('defects get references, need a resolution to close, and an open critical defect blocks its release', async () => {
  const sos = await sosId();
  await as('founder', async (q) => {
    const [rel] = await q(`insert into releases (workspace_id, version, name) values ($1, '8.8.8', 'test') returning id`, [sos]);
    const [d] = await q(`insert into defects (workspace_id, ref, title, severity, found_in_release_id) values ($1, '', 'Crash on save', 'critical', $2) returning id, ref, reported_by`, [sos, rel.id]);
    assert.match(d.ref, /^DEF-\d{3}$/); assert.equal(d.reported_by, USERS.founder);
    const r = await q.savepoint(`update releases set status = 'released', released_at = now(), deployment_verified_by = $2, deployment_verified_at = now() where id = $1`, [rel.id, USERS.founder]);
    assert.equal(r.ok, false); assert.match(r.error, /critical defect/);
    assert.equal((await q.savepoint(`update defects set status = 'resolved' where id = $1`, [d.id])).ok, false, 'resolution required');
    await q(`update defects set status = 'resolved', resolution = 'Fixed in S1-11' where id = $1`, [d.id]);
    assert.equal((await q.savepoint(`update releases set status = 'released', released_at = now(), deployment_verified_by = $2, deployment_verified_at = now() where id = $1`, [rel.id, USERS.founder])).ok, true);
  });
});
