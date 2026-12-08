#!/usr/bin/env node
// Generates supabase/bootstrap/missionform.sql: the MissionForm product workspace (key MF),
// its releases, executable tasks, acceptance criteria and dependencies, from products/missionform/plan.json.
// Loaded on every Studio OS deploy. Idempotent: inserts are "on conflict do nothing"; then existing tasks are
// brought in line with the plan, but only forwards and never once the founder has accepted or released them
// (the app owns those decisions; the repo owns the plan text and agent evidence). Contains no people, churches or credentials.
// Usage: node scripts/build-missionform.mjs

import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const plan = JSON.parse(readFileSync(join(root, 'products/missionform/plan.json'), 'utf8'));
const q = v => (v === null || v === undefined ? 'null' : `'${String(v).replace(/'/g, "''")}'`);

// Checks before writing anything: unique refs, known releases, no dangling or circular dependencies.
const refs = new Set();
for (const t of plan.tasks) {
  if (refs.has(t.ref)) throw new Error(`duplicate task ${t.ref}`);
  refs.add(t.ref);
}
const releaseKeys = new Set(plan.releases.map(r => r.key));
for (const t of plan.tasks) {
  if (!releaseKeys.has(t.release)) throw new Error(`${t.ref}: unknown release ${t.release}`);
  if (!t.acceptance.length) throw new Error(`${t.ref}: no acceptance criteria`);
  for (const d of t.deps) if (!refs.has(d)) throw new Error(`${t.ref}: dangling dependency ${d}`);
}
const byRef = new Map(plan.tasks.map(t => [t.ref, t]));
const visiting = new Set(), done = new Set();
const visit = (r, path) => {
  if (done.has(r)) return;
  if (visiting.has(r)) throw new Error(`dependency cycle: ${[...path, r].join(' -> ')}`);
  visiting.add(r);
  for (const d of byRef.get(r).deps) visit(d, [...path, r]);
  visiting.delete(r); done.add(r);
};
for (const r of refs) visit(r, []);

const order = { P0: 0, P1: 1, P2: 2, LATER: 3 };
const status = t => t.blocked ? 'blocked' : ['review', 'in_development'].includes(t.status) ? t.status : t.deps.length ? 'backlog' : 'ready';
const priority = t => t.release === 'P0' ? 1 : t.release === 'P1' ? 1 : t.release === 'P2' ? 2 : 3;

const out = [];
const w = plan.workspace;
out.push(`-- MissionForm product workspace (MF): releases, tasks, acceptance criteria, dependencies. Generated from products/missionform/plan.json; do not edit.`);
out.push(`insert into workspaces (kind, key, name, description) values ('product', ${q(w.key)}, ${q(w.name)}, ${q(w.description)}) on conflict (key) do nothing;`);
out.push(`create temporary table _ws as select id from workspaces where key = ${q(w.key)};`);
for (const r of plan.releases) {
  out.push(`insert into releases (workspace_id, version, name) select id, ${q(r.version)}, ${q(r.name)} from _ws on conflict do nothing;`);
}
const rel = key => `(select r.id from releases r where r.workspace_id = (select id from _ws) and r.version = ${q(plan.releases.find(r => r.key === key).version)})`;

const tasks = [...plan.tasks].sort((a, b) => order[a.release] - order[b.release] || a.ref.localeCompare(b.ref));
for (const t of tasks) {
  const desc = `Workstream ${t.workstream}. Sources: ${t.sources}.`;
  out.push(`insert into tasks (workspace_id, ref, module, title, description, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, security_critical, needs_refinement, target_release_id, acceptance_criteria)
select w.id, ${q(t.ref)}, ${q(t.module)}, ${q(t.title)}, ${q(desc)}, ${q(t.workstream)}, ${priority(t)}, ${t.release === 'LATER' ? 3 : 5}, ${q(status(t))}, ${q(t.blocked ?? null)}, ${t.eng}, ${t.founder}, ${t.security}, false, ${rel(t.release)}, ${q(t.acceptance.join('\n'))}
from _ws w on conflict do nothing;`);
  t.acceptance.forEach((a, i) => {
    out.push(`insert into acceptance_criteria (workspace_id, task_id, position, statement) select workspace_id, id, ${i + 1}, ${q(a)} from tasks where workspace_id = (select id from _ws) and ref = ${q(t.ref)} on conflict do nothing;`);
  });
  // Agent evidence is unverified until a person verifies it; guarded so a re-run doesn't duplicate it.
  for (const e of t.evidence ?? []) {
    const summary = q('Claude (build session): ' + e);
    out.push(`insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', ${summary}, 'agent_manual' from tasks t where workspace_id = (select id from _ws) and ref = ${q(t.ref)} and not exists (select 1 from evidence e where e.task_id = t.id and e.summary = ${summary});`);
  }
}
// Sync tasks that already exist: plan wording, estimates and release follow the repo; status only moves forward.
// Accepted, released or deferred tasks are the founder's and are never touched.
const rank = `case %s when 'in_development' then 1 when 'review' then 2 when 'testing' then 3 when 'accepted' then 4 when 'released' then 5 else 0 end`;
for (const t of tasks) {
  const desc = `Workstream ${t.workstream}. Sources: ${t.sources}.`;
  const s = q(status(t));
  out.push(`update tasks set module = ${q(t.module)}, title = ${q(t.title)}, description = ${q(desc)}, source_section = ${q(t.workstream)}, est_engineering_minutes = ${t.eng}, est_founder_minutes = ${t.founder}, security_critical = ${t.security}, target_release_id = ${rel(t.release)}, acceptance_criteria = ${q(t.acceptance.join('\n'))},
  status = case when ${rank.replace('%s', s)} > ${rank.replace('%s', 'status::text')} or (${s} = 'blocked' and status in ('backlog', 'ready')) then ${s}::task_status else status end,
  blocked_reason = case when ${s} = 'blocked' and status in ('backlog', 'ready', 'blocked') then ${q(t.blocked ?? null)} else blocked_reason end
where workspace_id = (select id from _ws) and ref = ${q(t.ref)} and status not in ('accepted', 'released', 'deferred');`);
}
for (const t of tasks) for (const d of t.deps) {
  out.push(`insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = ${q(t.ref)} and b.ref = ${q(d)} on conflict do nothing;`);
}
out.push(`drop table _ws;`);

mkdirSync(join(root, 'supabase/bootstrap'), { recursive: true });
writeFileSync(join(root, 'supabase/bootstrap/missionform.sql'), out.join('\n') + '\n');
const sum = k => plan.tasks.filter(t => !k || t.release === k).reduce((a, t) => [a[0] + t.eng, a[1] + t.founder], [0, 0]).map(m => m / 60);
console.log(`wrote supabase/bootstrap/missionform.sql: ${plan.tasks.length} tasks`);
for (const r of plan.releases) { const [e, f] = sum(r.key); console.log(`  ${r.name}: ${e} engineering h, ${f} founder h`); }
