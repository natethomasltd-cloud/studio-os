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


function productSql() {
  const out = [];
  out.push(`-- Studio OS product workspace: requirements, epics, tasks, criteria, agents, templates and knowledge. Generated; do not edit.`);
  out.push(`insert into workspaces (kind, key, name, description) values ('product', 'SOS', 'Studio OS', 'The studio operating system. Its own first internal product.') on conflict (key) do nothing;`);
  out.push(`create temporary table _ws as select id from workspaces where key = 'SOS';`);

  for (const k of ['S1', 'R1', 'R2', 'R3', 'R4', 'LATER']) {
    const r = backlog.releases[k];
    out.push(`insert into releases (workspace_id, version, name) select id, ${q(r.version)}, ${q(k === 'R4' ? 'R4 Keep: first operational release' : r.name)} from _ws on conflict do nothing;`);
  }
  const rel = (k) => `(select r.id from releases r where r.workspace_id = (select id from _ws) and r.version = ${q(backlog.releases[k].version)})`;

  for (const r of backlog.requirements) {
    out.push(`insert into requirements (workspace_id, ref, title, source_doc, source_line, section, grp, kind, security_critical, requirement_type) select id, ${q(r.ref)}, ${q(r.text)}, ${q(r.source)}, ${r.line}, ${q(r.section)}, ${q(r.group)}, ${q(r.kind)}, ${r.securityCritical}, ${q(r.type)} from _ws on conflict do nothing;`);
  }
  for (const e of backlog.epics) {
    out.push(`insert into epics (workspace_id, ref, title, module, source_section, target_release_id) select id, ${q(e.ref)}, ${q(e.title)}, ${q(e.module)}, ${q(e.section)}, ${rel(e.release)} from _ws on conflict do nothing;`);
  }
  for (const t of backlog.tasks) {
    const exec = t.type === 'executable';
    const desc = t.description ?? (exec ? null : `Drafted from ${t.requirementRefs.length} requirement${t.requirementRefs.length > 1 ? 's' : ''} in the spec. Refine into one or more executable tasks (scope, acceptance criteria, estimate) before work starts.`);
    out.push(`insert into tasks (workspace_id, ref, module, title, description, source_section, priority, business_impact, status, blocked_reason, est_engineering_minutes, est_founder_minutes, security_critical, needs_refinement, target_release_id, epic_id, source_key, acceptance_criteria)
select w.id, ${q(t.id)}, ${q(t.module)}, ${q(t.title)}, ${q(desc)}, ${q(t.epicSection)}, ${t.priority}, ${exec ? 5 : 3}, ${q(t.status)}, ${q(t.blocked)}, ${t.estimateEngineeringMinutes ?? 'null'}, ${t.estimateFounderMinutes ?? 'null'}, ${t.securityCritical}, ${!exec}, ${rel(t.release)},
  (select id from epics where workspace_id = w.id and ref = ${q(t.epic)}), ${q(t.key ?? null)}, ${q(t.acceptance.length ? t.acceptance.join('\n') : null)}
from _ws w on conflict do nothing;`);
    if (t.requirementRefs.length) {
      out.push(`insert into task_requirements (workspace_id, task_id, requirement_id) select t.workspace_id, t.id, r.id from tasks t join requirements r on r.workspace_id = t.workspace_id where t.workspace_id = (select id from _ws) and t.ref = ${q(t.id)} and r.ref = any (array[${t.requirementRefs.map(q).join(',')}]) on conflict do nothing;`);
    }
    t.acceptance.forEach((a, i) => {
      out.push(`insert into acceptance_criteria (workspace_id, task_id, position, statement) select workspace_id, id, ${i + 1}, ${q(a)} from tasks where workspace_id = (select id from _ws) and ref = ${q(t.id)} on conflict do nothing;`);
    });
    for (const e of t.evidence) {
      out.push(`insert into evidence (workspace_id, task_id, kind, summary, submitted_via) select workspace_id, id, 'test_run', ${q('Claude (build session): ' + e)}, 'agent_manual' from tasks where workspace_id = (select id from _ws) and ref = ${q(t.id)};`);
    }
  }
  for (const t of backlog.tasks) for (const d of t.deps) {
    out.push(`insert into task_dependencies (workspace_id, task_id, depends_on_id) select a.workspace_id, a.id, b.id from tasks a join tasks b on b.workspace_id = a.workspace_id where a.workspace_id = (select id from _ws) and a.ref = ${q(t.id)} and b.ref = ${q(d)} on conflict do nothing;`);
  }
  out.push(`insert into task_code_refs (workspace_id, task_id, kind, value, url) select workspace_id, id, 'repository', 'natethomasltd-cloud/studio-os', 'https://github.com/natethomasltd-cloud/studio-os' from tasks where workspace_id = (select id from _ws) and not needs_refinement and ref ~ '^(S1|R1)-';`);

  const agents = [
    ['OVERWATCH', 'overwatch_chatgpt', 'ChatGPT-based chief of staff: strategic review, requirements refinement and prompt preparation.'],
    ['Claude Code', 'claude_code', 'Architecture and implementation.'],
    ['Codex', 'codex', 'Engineering, independent review, testing and verification.'],
  ];
  for (const [name, kind, desc] of agents) out.push(`insert into ai_agents (name, recipient_kind, description) values (${q(name)}, ${q(kind)}, ${q(desc)}) on conflict (name) do nothing;`);
  for (const kind of ['claude_code', 'codex', 'overwatch_chatgpt', 'custom']) {
    out.push(`insert into prompt_templates (recipient_kind, name, purpose, body) values (${q(kind)}, 'Default assignment', 'Development assignment generated from a task', ${q(read(`prompts/templates/${kind}.md`))}) on conflict do nothing;`);
  }

  // Governing standards: every standard line, compiled into one approved record that assignments include by default.
  const bySection = new Map();
  for (const r of backlog.requirements.filter(r => r.type === 'standard')) {
    const key = `${r.section} ${r.sectionTitle}`;
    if (!bySection.has(key)) bySection.set(key, []);
    bySection.get(key).push(r);
  }
  let body = `# Governing standards\n\nEvery standard in the master specification and amendments, compiled automatically. These govern all work; they are never tasks. Each line keeps its source reference.\n`;
  for (const [sec, rs] of bySection) body += `\n## ${sec}\n\n` + rs.map(r => `- ${r.text} (\`${r.ref}\`)`).join('\n') + '\n';
  const docs = [
    ['Governing standards', 'architecture_standard', 'Generated from docs/MASTER_SPECIFICATION.md and docs/AMENDMENTS.md', 'internal', body],
    ['Master specification', 'product_spec', 'docs/MASTER_SPECIFICATION.md', 'confidential', read('docs/MASTER_SPECIFICATION.md')],
    ['Approved amendments', 'product_spec', 'docs/AMENDMENTS.md', 'confidential', read('docs/AMENDMENTS.md')],
    ['Decision log', 'decision', 'docs/DECISIONS.md', 'confidential', read('docs/DECISIONS.md')],
  ];
  for (const [title, cat, src, sens, text] of docs) {
    out.push(`with rec as (insert into knowledge_records (workspace_id, category, title, source, sensitivity) select id, ${q(cat)}, ${q(title)}, ${q(src)}, ${q(sens)} from _ws returning id)
insert into knowledge_revisions (record_id, body, origin, status) select id, ${q(text)}, 'imported', 'approved' from rec;`);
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
