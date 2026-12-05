import 'server-only';
import type { Query } from './db';

export type Me = { id: string; email: string; display_name: string | null; role: string | null; is_staff: boolean };
export type Branding = { studio_name: string; logo_url: string | null; portal_name: string; email_from_name: string | null; email_from_address: string | null; email_domain: string | null };

export async function getMe(q: Query): Promise<Me | null> {
  const [me] = await q<Me>(`select p.id, p.email, p.display_name, current_studio_role()::text as role, is_staff() as is_staff
    from profiles p where p.id = auth.uid()`);
  return me ?? null;
}

export async function getBranding(q: Query): Promise<Branding> {
  const [b] = await q<Branding>(`select studio_name, logo_url, portal_name, email_from_name, email_from_address, email_domain from studio_settings`);
  return b ?? { studio_name: 'Studio OS', logo_url: null, portal_name: 'Client Portal', email_from_name: null, email_from_address: null, email_domain: null };
}

export type Workspace = { id: string; key: string; name: string; kind: string; description: string | null };
export async function getWorkspace(q: Query, key: string) {
  const [w] = await q<Workspace>(`select id, key, name, kind::text, description from workspaces where key = $1`, [key]);
  return w ?? null;
}
export async function listProducts(q: Query) {
  return q<Workspace & { open: number; total: number }>(`select w.id, w.key, w.name, w.kind::text, w.description,
      (select count(*)::int from tasks t where t.workspace_id = w.id and t.status not in ('accepted','released','deferred')) open,
      (select count(*)::int from tasks t where t.workspace_id = w.id) total
    from workspaces w where w.kind = 'product' order by w.name`);
}

export type TaskRow = {
  id: string; ref: string; module: string | null; title: string; status: string; priority: number; business_impact: number;
  security_critical: boolean; est_engineering_minutes: number | null; est_founder_minutes: number | null;
  release_version: string | null; release_name: string | null; open_dependencies: number; unblocks: number; requirement_count: number; source_section: string | null;
};

export type TaskFilter = { status?: string; module?: string; release?: string; q?: string; security?: boolean; ready?: boolean; sort?: string };

export async function listTasks(q: Query, wsId: string, f: TaskFilter) {
  const where: string[] = ['t.workspace_id = $1'];
  const params: unknown[] = [wsId];
  const add = (sql: string, v: unknown) => { params.push(v); where.push(sql.replace('?', `$${params.length}`)); };
  if (f.status === 'open') where.push(`t.status not in ('accepted','released','deferred')`);
  else if (f.status) add('t.status = ?::task_status', f.status);
  if (f.module) add('t.module = ?', f.module);
  if (f.release) add('r.version = ?', f.release);
  if (f.q) { params.push(`%${f.q}%`); where.push(`(t.title ilike $${params.length} or t.ref ilike $${params.length})`); }
  if (f.security) where.push('t.security_critical');
  if (f.ready) where.push(`t.open_dependencies = 0 and t.status in ('backlog','ready')`);
  const order = f.sort === 'ref' ? 't.ref' : f.sort === 'module' ? 't.module, t.priority, t.ref'
    : `case t.status when 'review' then 0 when 'testing' then 1 when 'in_development' then 2 when 'blocked' then 3 when 'ready' then 4 when 'backlog' then 5 else 6 end, r.version nulls last, t.priority, t.ref`;
  return q<TaskRow>(`select t.id, t.ref, t.module, t.title, t.status::text, t.priority, t.business_impact, t.security_critical,
      t.est_engineering_minutes, t.est_founder_minutes, r.version as release_version, r.name as release_name,
      t.open_dependencies::int, t.unblocks::int, t.source_section,
      (select count(*)::int from task_requirements tr where tr.task_id = t.id) requirement_count
    from task_readiness t left join releases r on r.id = t.target_release_id
    where ${where.join(' and ')} order by ${order} limit 500`, params);
}

export async function taskFacets(q: Query, wsId: string) {
  const modules = await q<{ module: string; n: number }>(`select module, count(*)::int n from tasks where workspace_id = $1 and module is not null group by module order by module`, [wsId]);
  const releases = await q<{ id: string; version: string; name: string; status: string }>(`select id, version, name, status::text from releases where workspace_id = $1 order by case when version = 'later' then 'zzz' else version end`, [wsId]);
  const counts = await q<{ status: string; n: number }>(`select status::text, count(*)::int n from tasks where workspace_id = $1 group by status`, [wsId]);
  return { modules, releases, counts: Object.fromEntries(counts.map(c => [c.status, c.n])) as Record<string, number> };
}

export type TaskDetail = TaskRow & {
  workspace_id: string; description: string | null; business_justification: string | null; acceptance_criteria: string | null;
  implementation_notes: string | null; security_notes: string | null; blocked_reason: string | null;
  actual_engineering_minutes: number | null; actual_founder_minutes: number | null; target_release_id: string | null;
  actual_release_id: string | null; assignee_agent_id: string | null; updated_at: string;
};

export async function getTask(q: Query, wsId: string, ref: string) {
  const [task] = await q<TaskDetail>(`select t.*, t.status::text, r.version as release_version, r.name as release_name, t.open_dependencies::int, t.unblocks::int,
      (select count(*)::int from task_requirements tr where tr.task_id = t.id) requirement_count
    from task_readiness t left join releases r on r.id = t.target_release_id where t.workspace_id = $1 and t.ref = $2`, [wsId, ref]);
  if (!task) return null;
  const [requirements, dependsOn, dependents, evidence, codeRefs, assignments, approvals] = await Promise.all([
    q<{ ref: string; title: string; source_doc: string; source_line: number; security_critical: boolean }>(`select r.ref, r.title, r.source_doc, r.source_line, r.security_critical from task_requirements tr join requirements r on r.id = tr.requirement_id where tr.task_id = $1 order by r.ref`, [task.id]),
    q<{ id: string; ref: string; title: string; status: string }>(`select p.id, p.ref, p.title, p.status::text from task_dependencies d join tasks p on p.id = d.depends_on_id where d.task_id = $1 order by p.ref`, [task.id]),
    q<{ id: string; ref: string; title: string; status: string }>(`select c.id, c.ref, c.title, c.status::text from task_dependencies d join tasks c on c.id = d.task_id where d.depends_on_id = $1 order by c.ref`, [task.id]),
    q<{ id: string; kind: string; summary: string; url: string | null; submitted_via: string; verified_at: string | null; created_at: string; submitter: string | null; verifier: string | null; assignment_id: string | null }>(`select e.id, e.kind, e.summary, e.url, e.submitted_via, e.verified_at, e.created_at, e.assignment_id,
        ps.display_name submitter, pv.display_name verifier from evidence e left join profiles ps on ps.id = e.submitted_by left join profiles pv on pv.id = e.verified_by where e.task_id = $1 order by e.created_at desc`, [task.id]),
    q<{ id: string; kind: string; value: string; url: string | null }>(`select id, kind, value, url from task_code_refs where task_id = $1 order by created_at`, [task.id]),
    q<{ id: string; version: number; agent: string; status: string; created_at: string; content_hash: string }>(`select a.id, a.version, g.name agent, a.status, a.created_at, a.content_hash from assignments a join ai_agents g on g.id = a.agent_id where a.task_id = $1 order by a.version desc`, [task.id]),
    q<{ id: string; kind: string; decision: string; authority: string; note: string | null; created_at: string; approver: string | null }>(`select a.id, a.kind, a.decision, a.authority, a.note, a.created_at, p.display_name approver from approvals a left join profiles p on p.id = a.approver_id where a.subject_type = 'task' and a.subject_id = $1 order by a.created_at desc`, [task.id]),
  ]);
  return { task, requirements, dependsOn, dependents, evidence, codeRefs, assignments, approvals };
}

export async function recommend(q: Query, wsId: string, minutes: number) {
  return q<{ task_id: string; ref: string; title: string; module: string | null; priority: number; status: string; est_founder_minutes: number; est_engineering_minutes: number | null; score: number; reason: string }>(
    `select task_id, ref, title, module, priority, status::text, est_founder_minutes, est_engineering_minutes, score, reason from recommend_tasks($1, $2, 8)`, [wsId, minutes]);
}

export async function needsEstimate(q: Query, wsId: string) {
  const [r] = await q<{ n: number }>(`select count(*)::int n from task_readiness t join releases r on r.id = t.target_release_id where t.workspace_id = $1 and t.est_founder_minutes is null and t.status in ('backlog','ready') and t.open_dependencies = 0 and r.version <> 'later'`, [wsId]);
  return r?.n ?? 0;
}

export async function blockedTasks(q: Query, wsId: string) {
  return q<{ ref: string; title: string; blocked_reason: string | null; status: string; open_dependencies: number }>(
    `select ref, title, blocked_reason, status::text, open_dependencies::int from task_readiness where workspace_id = $1 and (status = 'blocked' or (open_dependencies > 0 and status in ('backlog','ready'))) and est_founder_minutes is not null order by priority, ref limit 8`, [wsId]);
}

// ---------- Knowledge ----------

export type KnowledgeRow = { id: string; title: string; category: string; sensitivity: string; source: string | null; workspace_key: string | null; revision: number | null; origin: string | null; approved_at: string | null; has_draft: boolean; created_at: string };
export async function listKnowledge(q: Query, f: { category?: string; q?: string }) {
  const params: unknown[] = []; const where = ['k.archived_at is null'];
  if (f.category) { params.push(f.category); where.push(`k.category = $${params.length}::knowledge_category`); }
  if (f.q) { params.push(`%${f.q}%`); where.push(`k.title ilike $${params.length}`); }
  return q<KnowledgeRow>(`select k.id, k.title, k.category::text, k.sensitivity::text, k.source, w.key workspace_key, k.revision, k.origin::text, k.approved_at, k.has_draft, k.created_at
    from knowledge_current k left join workspaces w on w.id = k.workspace_id where ${where.join(' and ')} order by k.category, k.title`, params);
}

export async function getKnowledge(q: Query, id: string) {
  const [record] = await q<{ id: string; title: string; category: string; sensitivity: string; source: string | null; workspace_id: string | null; workspace_key: string | null }>(
    `select k.id, k.title, k.category::text, k.sensitivity::text, k.source, k.workspace_id, w.key workspace_key from knowledge_records k left join workspaces w on w.id = k.workspace_id where k.id = $1`, [id]);
  if (!record) return null;
  const revisions = await q<{ id: string; revision: number; body: string; origin: string; status: string; content_hash: string; created_at: string; approved_at: string | null; author: string | null; approver: string | null }>(
    `select v.id, v.revision, v.body, v.origin::text, v.status::text, v.content_hash, v.created_at, v.approved_at, pa.display_name author, pp.display_name approver
     from knowledge_revisions v left join profiles pa on pa.id = v.created_by left join profiles pp on pp.id = v.approved_by where v.record_id = $1 order by v.revision desc`, [id]);
  return { record, revisions };
}

// Knowledge offered as context for an assignment: approved text tied to this workspace or studio-wide.
export async function contextCandidates(q: Query, wsId: string) {
  return q<{ id: string; title: string; category: string; sensitivity: string; revision_id: string; revision: number; chars: number; scope: string }>(
    `select k.id, k.title, k.category::text, k.sensitivity::text, k.revision_id, k.revision, length(k.body)::int chars,
       case when k.workspace_id is null then 'Studio-wide' else 'This product' end scope
     from knowledge_current k where k.revision_id is not null and k.archived_at is null and (k.workspace_id = $1 or k.workspace_id is null)
     order by (k.sensitivity = 'restricted'), k.category, k.title`, [wsId]);
}

export async function listAgents(q: Query) {
  return q<{ id: string; name: string; recipient_kind: string; description: string | null }>(`select id, name, recipient_kind::text, description from ai_agents where active order by case recipient_kind when 'claude_code' then 1 when 'codex' then 2 when 'overwatch_chatgpt' then 3 else 4 end`);
}

export async function listReleases(q: Query, wsId: string) {
  return q<{ id: string; version: string; name: string; status: string; target_date: string | null; released_at: string | null; deployment_url: string | null; deployment_verified_at: string | null; changelog: string | null; known_limitations: string | null; total: number; done: number; open: number }>(
    `select r.id, r.version, r.name, r.status::text, r.target_date, r.released_at, r.deployment_url, r.deployment_verified_at, r.changelog, r.known_limitations,
       count(t.id)::int total, count(t.id) filter (where t.status in ('accepted','released'))::int done,
       count(t.id) filter (where t.status not in ('accepted','released','deferred'))::int open
     from releases r left join tasks t on t.target_release_id = r.id where r.workspace_id = $1
     group by r.id order by case when r.version = 'later' then 'zzz' else r.version end`, [wsId]);
}
