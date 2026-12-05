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
  security_critical: boolean; est_engineering_minutes: number | null; est_founder_minutes: number | null; estimate_provisional: boolean;
  release_version: string | null; release_name: string | null; open_dependencies: number; unblocks: number; requirement_count: number; source_section: string | null;
  needs_refinement: boolean; epic_ref: string | null; epic_title: string | null; open_defects: number;
};

export type TaskFilter = { status?: string; module?: string; release?: string; q?: string; security?: boolean; ready?: boolean; sort?: string; provisional?: boolean; kind?: string; epic?: string };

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
  if (f.provisional) where.push('t.estimate_provisional');
  if (f.kind === 'executable') where.push('not t.needs_refinement');
  else if (f.kind === 'draft') where.push('t.needs_refinement');
  if (f.epic) add('e.ref = ?', f.epic);
  if (f.ready) where.push(`t.open_dependencies = 0 and t.status in ('backlog','ready')`);
  const order = f.sort === 'ref' ? 't.ref' : f.sort === 'module' ? 't.module, t.priority, t.ref'
    : `case t.status when 'review' then 0 when 'testing' then 1 when 'in_development' then 2 when 'blocked' then 3 when 'ready' then 4 when 'backlog' then 5 else 6 end, r.version nulls last, t.priority, t.ref`;
  return q<TaskRow>(`select t.id, t.ref, t.module, t.title, t.status::text, t.priority, t.business_impact, t.security_critical,
      t.est_engineering_minutes, t.est_founder_minutes, t.estimate_provisional, r.version as release_version, r.name as release_name,
      t.open_dependencies::int, t.unblocks::int, t.source_section, t.needs_refinement, e.ref epic_ref, e.title epic_title,
      (select count(*)::int from task_requirements tr where tr.task_id = t.id) requirement_count,
      (select count(*)::int from defects d where d.found_in_task_id = t.id and d.status in ('open','fixing')) open_defects
    from task_readiness t left join releases r on r.id = t.target_release_id left join epics e on e.id = t.epic_id
    where ${where.join(' and ')} order by ${order} limit 500`, params);
}

export async function taskFacets(q: Query, wsId: string) {
  const modules = await q<{ module: string; n: number }>(`select module, count(*)::int n from tasks where workspace_id = $1 and module is not null group by module order by module`, [wsId]);
  const releases = await q<{ id: string; version: string; name: string; status: string }>(`select id, version, name, status::text from releases where workspace_id = $1 order by case when version = 'later' then 'zzz' else version end`, [wsId]);
  const counts = await q<{ status: string; n: number }>(`select status::text, count(*)::int n from tasks where workspace_id = $1 group by status`, [wsId]);
  const epics = await q<{ ref: string; title: string; version: string | null; n: number }>(`select e.ref, e.title, r.version, count(t.id)::int n from epics e left join releases r on r.id = e.target_release_id left join tasks t on t.epic_id = e.id where e.workspace_id = $1 group by e.id, r.version order by case when r.version = 'later' then 'zzz' else r.version end, e.ref`, [wsId]);
  const [kinds] = await q<{ executable: number; draft: number }>(`select count(*) filter (where not needs_refinement)::int executable, count(*) filter (where needs_refinement)::int draft from tasks where workspace_id = $1`, [wsId]);
  return { modules, releases, epics, kinds, counts: Object.fromEntries(counts.map(c => [c.status, c.n])) as Record<string, number> };
}

export type TaskDetail = TaskRow & {
  workspace_id: string; description: string | null; business_justification: string | null; acceptance_criteria: string | null;
  implementation_notes: string | null; security_notes: string | null; blocked_reason: string | null;
  actual_engineering_minutes: number | null; actual_founder_minutes: number | null; target_release_id: string | null;
  actual_release_id: string | null; assignee_agent_id: string | null; updated_at: string;
};

export async function getTask(q: Query, wsId: string, ref: string) {
  const [task] = await q<TaskDetail>(`select t.*, t.status::text, r.version as release_version, r.name as release_name, t.open_dependencies::int, t.unblocks::int,
      e.ref epic_ref, e.title epic_title, 0 open_defects,
      (select count(*)::int from task_requirements tr where tr.task_id = t.id) requirement_count
    from task_readiness t left join releases r on r.id = t.target_release_id left join epics e on e.id = t.epic_id where t.workspace_id = $1 and t.ref = $2`, [wsId, ref]);
  if (!task) return null;
  const [requirements, dependsOn, dependents, evidence, codeRefs, assignments, approvals, criteria, defects, standards] = await Promise.all([
    q<{ ref: string; title: string; source_doc: string; source_line: number; security_critical: boolean }>(`select r.ref, r.title, r.source_doc, r.source_line, r.security_critical from task_requirements tr join requirements r on r.id = tr.requirement_id where tr.task_id = $1 order by r.ref`, [task.id]),
    q<{ id: string; ref: string; title: string; status: string }>(`select p.id, p.ref, p.title, p.status::text from task_dependencies d join tasks p on p.id = d.depends_on_id where d.task_id = $1 order by p.ref`, [task.id]),
    q<{ id: string; ref: string; title: string; status: string }>(`select c.id, c.ref, c.title, c.status::text from task_dependencies d join tasks c on c.id = d.task_id where d.depends_on_id = $1 order by c.ref`, [task.id]),
    q<{ id: string; kind: string; summary: string; url: string | null; submitted_via: string; verified_at: string | null; created_at: string; submitter: string | null; verifier: string | null; assignment_id: string | null }>(`select e.id, e.kind, e.summary, e.url, e.submitted_via, e.verified_at, e.created_at, e.assignment_id,
        ps.display_name submitter, pv.display_name verifier from evidence e left join profiles ps on ps.id = e.submitted_by left join profiles pv on pv.id = e.verified_by where e.task_id = $1 order by e.created_at desc`, [task.id]),
    q<{ id: string; kind: string; value: string; url: string | null }>(`select id, kind, value, url from task_code_refs where task_id = $1 order by created_at`, [task.id]),
    q<{ id: string; version: number; agent: string; status: string; created_at: string; content_hash: string }>(`select a.id, a.version, g.name agent, a.status, a.created_at, a.content_hash from assignments a join ai_agents g on g.id = a.agent_id where a.task_id = $1 order by a.version desc`, [task.id]),
    q<{ id: string; kind: string; decision: string; authority: string; note: string | null; created_at: string; approver: string | null }>(`select a.id, a.kind, a.decision, a.authority, a.note, a.created_at, p.display_name approver from approvals a left join profiles p on p.id = a.approver_id where a.subject_type = 'task' and a.subject_id = $1 order by a.created_at desc`, [task.id]),
    q<Criterion>(`select c.id, c.position, c.statement, c.status::text, c.evidence_id, c.decided_at, p.display_name decider from acceptance_criteria c left join profiles p on p.id = c.decided_by where c.task_id = $1 order by c.position`, [task.id]),
    q<DefectRow>(`${DEFECT_SQL} where d.found_in_task_id = $1 or d.fix_task_id = $1 order by d.created_at desc`, [task.id]),
    q<{ ref: string; title: string }>(`select r.ref, r.title from task_standards ts join requirements r on r.id = ts.requirement_id where ts.task_id = $1 order by r.ref`, [task.id]),
  ]);
  return { task, requirements, dependsOn, dependents, evidence, codeRefs, assignments, approvals, criteria, defects, standards };
}

export type Criterion = { id: string; position: number; statement: string; status: string; evidence_id: string | null; decided_at: string | null; decider: string | null };
export type DefectRow = { id: string; ref: string; title: string; severity: string; status: string; steps: string | null; expected: string | null; actual: string | null; resolution: string | null; created_at: string; task_ref: string | null; reporter: string | null };
const DEFECT_SQL = `select d.id, d.ref, d.title, d.severity::text, d.status::text, d.steps, d.expected, d.actual, d.resolution, d.created_at, t.ref task_ref, p.display_name reporter
  from defects d left join tasks t on t.id = d.found_in_task_id left join profiles p on p.id = d.reported_by`;

export async function listDefects(q: Query, wsId: string, open = true) {
  return q<DefectRow>(`${DEFECT_SQL} where d.workspace_id = $1 and ($2::boolean is false or d.status in ('open','fixing'))
    order by case d.severity when 'critical' then 0 when 'high' then 1 when 'medium' then 2 else 3 end, d.created_at desc limit 200`, [wsId, open]);
}

// Requirements by type, with how many tasks deliver each one (requirement_trace view).
export async function traceSummary(q: Query, wsId: string) {
  return q<{ requirement_type: string; total: number; traced: number; accepted: number }>(
    `select requirement_type::text, count(*)::int total, count(*) filter (where tasks > 0)::int traced, count(*) filter (where delivered > 0)::int accepted
     from requirement_trace where workspace_id = $1 group by 1 order by 1`, [wsId]);
}

export async function listStandards(q: Query, wsId: string) {
  return q<{ ref: string; title: string; section: string; grp: string; security_critical: boolean; source_doc: string; source_line: number; governs: number }>(
    `select r.ref, r.title, r.section, r.grp, r.security_critical, r.source_doc, r.source_line, v.governs from requirement_trace v join requirements r on r.id = v.id where v.workspace_id = $1 and v.requirement_type = 'standard' order by r.section, r.source_line`, [wsId]);
}

export type Rec = { task_id: string; ref: string; title: string; module: string | null; priority: number; status: string; est_founder_minutes: number; est_engineering_minutes: number | null; estimate_provisional: boolean; business_impact: number; unblocks: number; security_critical: boolean; score: number; reason: string };
export async function recommend(q: Query, wsId: string, minutes: number, limit = 8) {
  return q<Rec>(`select task_id, ref, title, module, priority, status::text, est_founder_minutes, est_engineering_minutes, estimate_provisional, business_impact, unblocks::int, security_critical, score, reason from recommend_tasks($1, $2, $3)`, [wsId, minutes, limit]);
}

export async function provisionalCount(q: Query, wsId: string) {
  const [r] = await q<{ n: number }>(`select count(*)::int n from tasks where workspace_id = $1 and estimate_provisional`, [wsId]);
  return r?.n ?? 0;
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

// ---------- Dashboard summaries (all from real rows; nothing invented) ----------

export async function releaseSummary(q: Query, wsId: string) {
  return q<{ id: string; version: string; name: string; status: string; target_date: string | null; by_status: Record<string, number>; total: number }>(
    `select r.id, r.version, r.name, r.status::text, r.target_date,
       coalesce(jsonb_object_agg(t.status, t.n) filter (where t.status is not null), '{}') by_status, coalesce(sum(t.n), 0)::int total
     from releases r left join (select target_release_id, status::text, count(*)::int n from tasks where workspace_id = $1 group by 1, 2) t on t.target_release_id = r.id
     where r.workspace_id = $1 group by r.id order by case when r.version = 'later' then 'zzz' else r.version end`, [wsId]);
}

export async function moduleSummary(q: Query, wsId: string, version?: string) {
  return q<{ module: string; total: number; accepted: number; review: number; open: number; blocked: number; security: number; requirements: number }>(
    `select coalesce(t.module, 'Unassigned') module, count(*)::int total,
       count(*) filter (where t.status in ('accepted','released'))::int accepted,
       count(*) filter (where t.status in ('review','testing'))::int review,
       count(*) filter (where t.status not in ('accepted','released','deferred'))::int open,
       count(*) filter (where t.status = 'blocked' or t.open_dependencies > 0)::int blocked,
       count(*) filter (where t.security_critical)::int security,
       coalesce(sum((select count(*) from task_requirements tr where tr.task_id = t.id)), 0)::int requirements
     from task_readiness t left join releases r on r.id = t.target_release_id
     where t.workspace_id = $1 and ($2::text is null or r.version = $2) and coalesce(r.version, '') <> 'later'
     group by 1 order by count(*) filter (where t.status in ('review','testing')) desc, count(*) desc`, [wsId, version ?? null]);
}

export async function coverage(q: Query, wsId: string) {
  const [c] = await q<{ total: number; linked: number; accepted: number; security: number; security_accepted: number }>(
    `select count(*)::int total,
       count(*) filter (where exists (select 1 from task_requirements tr where tr.requirement_id = r.id))::int linked,
       count(*) filter (where exists (select 1 from task_requirements tr join tasks t on t.id = tr.task_id where tr.requirement_id = r.id and t.status in ('accepted','released')))::int accepted,
       count(*) filter (where r.security_critical)::int security,
       count(*) filter (where r.security_critical and exists (select 1 from task_requirements tr join tasks t on t.id = tr.task_id where tr.requirement_id = r.id and t.status in ('accepted','released')))::int security_accepted
     from requirements r where r.workspace_id = $1 and r.requirement_type = 'requirement'`, [wsId]);
  return c;
}

export async function statusCounts(q: Query, wsId: string) {
  const rows = await q<{ status: string; n: number }>(`select status::text, count(*)::int n from tasks where workspace_id = $1 group by 1`, [wsId]);
  return Object.fromEntries(rows.map(r => [r.status, r.n])) as Record<string, number>;
}

export async function pendingKnowledge(q: Query) {
  return q<{ id: string; title: string; revision: number; origin: string }>(
    `select k.id, k.title, v.revision, v.origin::text from knowledge_revisions v join knowledge_records k on k.id = v.record_id where v.status = 'draft' order by v.created_at desc limit 5`);
}

export async function unverifiedEvidence(q: Query, wsId: string) {
  return q<{ ref: string; title: string; n: number }>(
    `select t.ref, t.title, count(*)::int n from evidence e join tasks t on t.id = e.task_id where t.workspace_id = $1 and e.verified_at is null group by t.ref, t.title order by t.ref`, [wsId]);
}

export async function assignmentActivity(q: Query) {
  const agents = await q<{ id: string; name: string; recipient_kind: string; total: number; waiting: number; returned: number; last_at: string | null }>(
    `select g.id, g.name, g.recipient_kind::text, count(a.id)::int total,
       count(a.id) filter (where a.status in ('generated','exported'))::int waiting,
       count(a.id) filter (where a.status = 'result_submitted')::int returned, max(a.created_at) last_at
     from ai_agents g left join assignments a on a.agent_id = g.id where g.active group by g.id
     order by case g.recipient_kind when 'overwatch_chatgpt' then 1 when 'claude_code' then 2 when 'codex' then 3 else 4 end`);
  const recent = await q<{ ref: string; version: number; agent: string; status: string; created_at: string }>(
    `select t.ref, a.version, g.name agent, a.status, a.created_at from assignments a join tasks t on t.id = a.task_id join ai_agents g on g.id = a.agent_id order by a.created_at desc limit 4`);
  return { agents, recent };
}

const STATUS_WORD: Record<string, string> = { backlog: 'Backlog', ready: 'Ready', in_development: 'In development', blocked: 'Blocked', review: 'Review', testing: 'Testing', accepted: 'Accepted', released: 'Released', deferred: 'Deferred' };

// Human sentences from the audit log. Founder and admin only (the log's own policy); others get nothing.
export async function recentActivity(q: Query, limit = 10) {
  const rows = await q<{ id: number; at: string; table_name: string; action: string; o: Record<string, any> | null; n: Record<string, any> | null; who: string | null }>(
    `select a.id, a.at, a.table_name, a.action, a.old_row o, a.new_row n, p.display_name who from audit_log a left join profiles p on p.id = a.actor
     where a.actor is not null and a.table_name in ('tasks','evidence','approvals','knowledge_revisions','knowledge_records','assignments','assignment_results','releases','studio_settings')
     order by a.id desc limit 80`);
  const taskIds = [...new Set(rows.map(r => r.n?.task_id ?? r.o?.task_id ?? (r.table_name === 'approvals' ? r.n?.subject_id : null)).filter(Boolean))];
  const refs = taskIds.length ? Object.fromEntries((await q<{ id: string; ref: string }>(`select id, ref from tasks where id = any($1::uuid[])`, [taskIds])).map(t => [t.id, t.ref])) : {};
  const out: { key: string; at: string; text: string; tone: string; href?: string }[] = [];
  for (const r of rows) {
    const who = r.who ?? 'Someone', n = r.n ?? {}, o = r.o ?? {};
    let text: string | null = null, tone = 'var(--border-strong)', href: string | undefined;
    if (r.table_name === 'tasks' && r.action === 'UPDATE' && n.status !== o.status) { text = `${who} moved ${n.ref} to ${STATUS_WORD[n.status] ?? n.status}`; tone = n.status === 'accepted' ? 'var(--ok)' : n.status === 'blocked' ? 'var(--danger)' : 'var(--accent)'; href = `/studio/products/SOS/tasks/${n.ref}`; }
    else if (r.table_name === 'tasks' && r.action === 'INSERT') { text = `${who} created ${n.ref}: ${n.title}`; href = `/studio/products/SOS/tasks/${n.ref}`; }
    else if (r.table_name === 'evidence' && r.action === 'INSERT') { text = `${n.submitted_via === 'agent_manual' ? 'Agent result' : 'Evidence'} added to ${refs[n.task_id] ?? 'a task'}`; tone = 'var(--info)'; }
    else if (r.table_name === 'evidence' && r.action === 'UPDATE' && n.verified_at && !o.verified_at) { text = `${who} verified evidence on ${refs[n.task_id] ?? 'a task'}`; tone = 'var(--ok)'; }
    else if (r.table_name === 'approvals' && r.action === 'INSERT') { text = `${who} ${n.decision} ${String(n.kind).replace('_', ' ')} on ${refs[n.subject_id] ?? n.subject_type}`; tone = n.decision === 'approved' ? 'var(--ok)' : 'var(--danger)'; }
    else if (r.table_name === 'knowledge_revisions' && (r.action === 'INSERT' || n.status !== o.status) && n.status !== 'superseded') { text = `${who} ${n.status === 'approved' ? 'approved' : n.status === 'rejected' ? 'rejected' : 'drafted'} knowledge revision ${n.revision}`; tone = n.status === 'approved' ? 'var(--ok)' : 'var(--info)'; }
    else if (r.table_name === 'assignments' && r.action === 'INSERT') { text = `${who} generated assignment ${refs[n.task_id] ?? ''}.${n.version}`; tone = 'var(--accent)'; }
    else if (r.table_name === 'releases' && r.action === 'UPDATE' && n.status === 'released' && o.status !== 'released') { text = `${who} released ${n.version} ${n.name}`; tone = 'var(--ok)'; }
    else if (r.table_name === 'studio_settings' && r.action === 'UPDATE') { text = `${who} updated studio branding`; }
    if (text) out.push({ key: String(r.id), at: r.at, text, tone, href });
    if (out.length >= limit) break;
  }
  return out;
}

export function ago(iso: string) {
  const s = Math.max(0, (Date.now() - new Date(iso).getTime()) / 1000);
  if (s < 60) return 'just now';
  if (s < 3600) return `${Math.floor(s / 60)} min ago`;
  if (s < 86400) return `${Math.floor(s / 3600)} h ago`;
  return `${Math.floor(s / 86400)} d ago`;
}

export async function dependents(q: Query, taskIds: string[]) {
  if (!taskIds.length) return {} as Record<string, { ref: string; title: string }[]>;
  const rows = await q<{ dep: string; ref: string; title: string }>(
    `select d.depends_on_id dep, t.ref, t.title from task_dependencies d join tasks t on t.id = d.task_id where d.depends_on_id = any($1::uuid[]) order by t.ref`, [taskIds]);
  const out: Record<string, { ref: string; title: string }[]> = {};
  for (const r of rows) (out[r.dep] ??= []).push({ ref: r.ref, title: r.title });
  return out;
}
