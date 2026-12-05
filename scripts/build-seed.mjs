#!/usr/bin/env node
// Generates SQL seed files from the backlog, the S1 plan, the prompt templates and the docs.
//   supabase/seed.sql            dev and staging: synthetic users and the Ridgeline Waste demo, plus everything below
//   supabase/bootstrap/product.sql  production: only the Studio OS product, backlog, agents, templates and knowledge
// Usage: node scripts/build-seed.mjs

import { readFileSync, writeFileSync, mkdirSync } from 'node:fs';
import { dirname, join } from 'node:path';
import { fileURLToPath } from 'node:url';

const root = join(dirname(fileURLToPath(import.meta.url)), '..');
const read = p => readFileSync(join(root, p), 'utf8');
const q = v => (v === null || v === undefined ? 'null' : `'${String(v).replace(/'/g, "''")}'`);
const backlog = JSON.parse(read('backlog/backlog.json'));
const plan = JSON.parse(read('backlog/s1-plan.json'));

const statusOf = { Backlog: 'backlog', Ready: 'ready' };

function productSql() {
  const out = [];
  out.push(`-- Studio OS product workspace, backlog, S1 plan, agents, templates and knowledge. Generated; do not edit.`);
  out.push(`insert into workspaces (kind, key, name, description) values ('product', 'SOS', 'Studio OS', 'The studio operating system. Its own first internal product.') on conflict (key) do nothing;`);
  out.push(`create temporary table _ws as select id from workspaces where key = 'SOS';`);

  // Releases
  const releases = [
    ['0.1.0', 'S1 Self-hosting', 'S1'], ['0.2.0', 'R1 Win', 'R1'], ['0.3.0', 'R2 Sell', 'R2'],
    ['0.4.0', 'R3 Build', 'R3'], ['1.0.0', 'R4 Keep: first operational release', 'R4'], ['later', 'Later', 'LATER'],
  ];
  for (const [v, name] of releases) {
    out.push(`insert into releases (workspace_id, version, name) select id, ${q(v)}, ${q(name)} from _ws on conflict do nothing;`);
  }
  const relVersion = { S1: '0.1.0', R1: '0.2.0', R2: '0.3.0', R3: '0.4.0', R4: '1.0.0', LATER: 'later' };

  // Requirements
  for (const r of backlog.requirements) {
    out.push(`insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical) select id, ${q(r.ref)}, ${q(r.text)}, ${q(r.source)}, ${r.line}, ${q(r.section)}, ${q(r.group)}, ${q(r.kind)}, ${r.securityCritical} from _ws on conflict do nothing;`);
  }

  // Spec-derived backlog tasks
  for (const t of backlog.tasks) {
    const rel = relVersion[t.release];
    out.push(`insert into tasks (workspace_id, ref, module, title, source_section, priority, status, security_critical, source_key, target_release_id, description)
select w.id, ${q(t.id)}, ${q(t.module)}, ${q(t.title)}, ${q(t.sourceSection)}, ${t.priority}, ${q(statusOf[t.status] ?? 'backlog')}, ${t.securityCritical}, ${q(t.key)},
  ${rel ? `(select r.id from releases r where r.workspace_id = w.id and r.version = ${q(rel)})` : 'null'},
  ${q(t.release === 'PRINCIPLE' ? 'Standing principle from the specification. It applies to every task; it is never "done".' : `Covers ${t.requirementRefs.length} requirement(s) from ${t.sourceSection}.`)}
from _ws w on conflict do nothing;`);
    out.push(`insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = ${q(t.id)} and r.ref = any (array[${t.requirementRefs.map(q).join(',')}]) on conflict do nothing;`);
  }

  // Curated S1 build tasks with estimates and dependencies
  for (const t of plan.tasks) {
    out.push(`insert into tasks (workspace_id, ref, module, title, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, acceptance_criteria, security_critical, target_release_id, description)
select w.id, ${q(t.ref)}, ${q(t.module)}, ${q(t.title)}, ${q(t.sources)}, 1, 5, ${q(t.status)}, ${q(t.blocked ?? null)}, ${t.eng}, ${t.founder}, ${q(t.acceptance)}, ${t.security},
  (select r.id from releases r where r.workspace_id = w.id and r.version = '0.1.0'), ${q(t.description ?? `Part of S1, the self-hosting release: ${t.title.charAt(0).toLowerCase() + t.title.slice(1)}. Built from ${t.sources}.`)}
from _ws w on conflict do nothing;`);
  }
  for (const t of plan.tasks) for (const d of t.deps) {
    out.push(`insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = ${q(t.ref)} and b.ref = ${q(d)} on conflict do nothing;`);
  }
  // Agent-reported evidence from the build session: unverified until a person checks it.
  for (const t of plan.tasks) for (const e of t.evidence ?? []) {
    out.push(`insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', ${q('Claude (build session): ' + e)}, 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = ${q(t.ref)};`);
  }
  out.push(`insert into task_code_refs (workspace_id, task_id, kind, value, url) select workspace_id, id, 'repository', 'natethomasltd-cloud/studio-os', 'https://github.com/natethomasltd-cloud/studio-os' from tasks where workspace_id = (select id from _ws) and ref like 'S1-%';`);

  // Agents and templates
  const agents = [
    ['OVERWATCH', 'overwatch_chatgpt', 'ChatGPT-based chief of staff: strategic review, requirements refinement and prompt preparation.'],
    ['Claude Code', 'claude_code', 'Architecture and implementation.'],
    ['Codex', 'codex', 'Engineering, independent review, testing and verification.'],
  ];
  for (const [name, kind, desc] of agents) {
    out.push(`insert into ai_agents (name, recipient_kind, description) values (${q(name)}, ${q(kind)}, ${q(desc)}) on conflict (name) do nothing;`);
  }
  for (const kind of ['claude_code', 'codex', 'overwatch_chatgpt', 'custom']) {
    out.push(`insert into prompt_templates (recipient_kind, name, purpose, body) values (${q(kind)}, 'Default assignment', 'Development assignment generated from a task', ${q(read(`prompts/templates/${kind}.md`))}) on conflict do nothing;`);
  }

  // Knowledge records imported from the repository docs, approved as imported founder documents.
  const docs = [
    ['Master specification', 'product_spec', 'docs/MASTER_SPECIFICATION.md', 'confidential'],
    ['Approved amendments', 'product_spec', 'docs/AMENDMENTS.md', 'confidential'],
    ['Decision log', 'decision', 'docs/DECISIONS.md', 'confidential'],
  ];
  for (const [title, cat, path, sens] of docs) {
    out.push(`with rec as (insert into knowledge_records (workspace_id, category, title, source, sensitivity) select id, ${q(cat)}, ${q(title)}, ${q(path)}, ${q(sens)} from _ws returning id)
insert into knowledge_revisions (record_id, body, origin, status) select id, ${q(read(path))}, 'imported', 'approved' from rec;`);
  }
  out.push(`drop table _ws;`);
  return out.join('\n') + '\n';
}

function devSql() {
  const users = [
    ['00000000-0000-4000-8000-000000000001', 'founder@studio.test', 'Founder (dev)'],
    ['00000000-0000-4000-8000-000000000002', 'admin@studio.test', 'Studio Admin (dev)'],
    ['00000000-0000-4000-8000-000000000003', 'contractor@studio.test', 'Contractor (dev)'],
    ['00000000-0000-4000-8000-000000000004', 'owner@ridgeline.test', 'Ridgeline Owner (demo)'],
    ['00000000-0000-4000-8000-000000000005', 'owner@otherco.test', 'Other Co Owner (demo)'],
  ];
  const out = [`-- DEV AND STAGING ONLY. Synthetic users and demo organizations. Never load into production.`];
  for (const [id, email, name] of users) {
    out.push(`insert into auth.users (id, email) values (${q(id)}, ${q(email)}) on conflict do nothing;`);
    out.push(`insert into profiles (id, email, display_name) values (${q(id)}, ${q(email)}, ${q(name)}) on conflict do nothing;`);
  }
  out.push(`insert into studio_members (user_id, role) values ('00000000-0000-4000-8000-000000000001', 'founder'), ('00000000-0000-4000-8000-000000000002', 'studio_admin'), ('00000000-0000-4000-8000-000000000003', 'contractor') on conflict do nothing;`);
  out.push(`update studio_settings set studio_name = 'Studio OS (dev)';`);
  out.push(`insert into organizations (id, name, industry, is_demo) values ('00000000-0000-4000-8000-0000000000a1', 'Ridgeline Waste (demo)', 'Waste management', true), ('00000000-0000-4000-8000-0000000000a2', 'Other Co (demo)', 'Construction', true) on conflict do nothing;`);
  out.push(`insert into organization_members (organization_id, user_id, role) values ('00000000-0000-4000-8000-0000000000a1', '00000000-0000-4000-8000-000000000004', 'customer_owner'), ('00000000-0000-4000-8000-0000000000a2', '00000000-0000-4000-8000-000000000005', 'customer_owner') on conflict do nothing;`);
  out.push(`insert into workspaces (id, kind, organization_id, key, name, is_demo) values ('00000000-0000-4000-8000-0000000000b1', 'engagement', '00000000-0000-4000-8000-0000000000a1', 'RIDGE', 'Ridgeline dispatch board (demo)', true), ('00000000-0000-4000-8000-0000000000b2', 'engagement', '00000000-0000-4000-8000-0000000000a2', 'OTHER', 'Other Co field app (demo)', true) on conflict do nothing;`);
  out.push(`insert into workspace_members (workspace_id, user_id) values ('00000000-0000-4000-8000-0000000000b1', '00000000-0000-4000-8000-000000000003') on conflict do nothing;`);
  out.push(`insert into requirements (workspace_id, ref, title, visibility) values ('00000000-0000-4000-8000-0000000000b1', 'RQ-001', 'Dispatchers see every route on one screen (demo)', 'published'), ('00000000-0000-4000-8000-0000000000b1', 'RQ-002', 'Internal note: margin target 55% (demo)', 'internal'), ('00000000-0000-4000-8000-0000000000b2', 'RQ-001', 'Crew clock-in from the field (demo)', 'published') on conflict do nothing;`);
  out.push(`insert into tasks (workspace_id, ref, title, visibility) values ('00000000-0000-4000-8000-0000000000b1', 'T-001', 'Route board layout (demo)', 'published'), ('00000000-0000-4000-8000-0000000000b1', 'T-002', 'Internal: pricing review (demo)', 'internal'), ('00000000-0000-4000-8000-0000000000b2', 'T-001', 'Clock-in screen (demo)', 'published') on conflict do nothing;`);
  return out.join('\n') + '\n';
}

const product = productSql();
mkdirSync(join(root, 'supabase/bootstrap'), { recursive: true });
writeFileSync(join(root, 'supabase/bootstrap/product.sql'), product);
// In dev, the founder approves imported knowledge (production bootstrap leaves approved_by to the real founder's first login).
writeFileSync(join(root, 'supabase/seed.sql'), devSql() + product +
  `update knowledge_revisions set approved_by = '00000000-0000-4000-8000-000000000001' where approved_by is null and status = 'approved';\n`);
console.log('wrote supabase/seed.sql and supabase/bootstrap/product.sql');
