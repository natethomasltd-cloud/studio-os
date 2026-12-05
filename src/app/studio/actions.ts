'use server';
import { redirect } from 'next/navigation';
import { revalidatePath } from 'next/cache';
import { studioQuery } from '@/lib/ctx';
import type { Query } from '@/lib/db';
import { buildAssignment, findSecrets } from '@/lib/assignment';

// Every action runs as the signed-in user inside one transaction. Rule violations come back as plain
// sentences on the page they came from (?err=), successes as a short confirmation (?ok=).

const str = (f: FormData, k: string) => { const v = f.get(k); return v === null ? null : String(v).trim() || null; };
const int = (f: FormData, k: string) => { const v = str(f, k); if (v === null) return null; const n = Number(v); if (!Number.isInteger(n) || n < 0) throw new Error(`${k.replace(/_/g, ' ')} must be a whole number`); return n; };
const back = (f: FormData) => { const b = str(f, 'back') ?? '/studio'; return b.startsWith('/studio') ? b : '/studio'; };
const withMsg = (path: string, key: 'ok' | 'err', msg: string) => {
  const [p, qs] = path.split('?');
  const params = new URLSearchParams(qs ?? '');
  params.delete('ok'); params.delete('err'); params.set(key, msg);
  return `${p}?${params.toString()}`;
};

async function act(form: FormData, fn: (q: Query) => Promise<string | void>, to?: (result: string | void) => string) {
  const path = back(form);
  let result: string | void;
  try {
    result = await studioQuery((q) => fn(q));
  } catch (e) {
    redirect(withMsg(path, 'err', (e as Error).message));
  }
  revalidatePath('/studio', 'layout');
  redirect(to ? to(result) : withMsg(path, 'ok', typeof result === 'string' ? result : 'Saved'));
}

async function taskByRef(q: Query, form: FormData) {
  const [t] = await q<{ id: string; workspace_id: string; ref: string }>(
    `select t.id, t.workspace_id, t.ref from tasks t join workspaces w on w.id = t.workspace_id where w.key = $1 and t.ref = $2`, [str(form, 'ws'), str(form, 'ref')]);
  if (!t) throw new Error('Task not found');
  return t;
}

export async function createTask(form: FormData) {
  await act(form, async (q) => {
    const [w] = await q<{ id: string; key: string }>(`select id, key from workspaces where key = $1`, [str(form, 'ws')]);
    if (!w) throw new Error('Product not found');
    const title = str(form, 'title');
    if (!title) throw new Error('Give the task a title');
    const [{ n }] = await q<{ n: number }>(`select coalesce(max(substring(ref from 'T-(\\d+)$')::int), 0) + 1 n from tasks where workspace_id = $1 and ref ~ '^T-\\d+$'`, [w.id]);
    const ref = `T-${String(n).padStart(3, '0')}`;
    await q(`insert into tasks (workspace_id, ref, title, module, priority, description, created_by) values ($1, $2, $3, $4, $5, $6, auth.uid())`,
      [w.id, ref, title, str(form, 'module'), int(form, 'priority') ?? 2, str(form, 'description')]);
    return ref;
  }, (ref) => `/studio/products/${str(form, 'ws')}/tasks/${ref}?ok=${encodeURIComponent('Task created')}`);
}

// Saves only the fields the submitting form contains, so each cell on the task page can edit its own part.
const TEXT_FIELDS = ['title', 'module', 'description', 'business_justification', 'acceptance_criteria', 'implementation_notes', 'security_notes'] as const;
const INT_FIELDS = ['priority', 'business_impact', 'est_engineering_minutes', 'est_founder_minutes', 'actual_engineering_minutes', 'actual_founder_minutes'] as const;

export async function updateTask(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const sets: string[] = []; const params: unknown[] = [t.id];
    const put = (col: string, v: unknown) => { params.push(v); sets.push(`${col} = $${params.length}`); };
    for (const f of TEXT_FIELDS) if (form.has(f)) {
      const v = str(form, f);
      if (f === 'title' && !v) throw new Error('A task needs a title');
      put(f, v);
    }
    for (const f of INT_FIELDS) if (form.has(f)) {
      const v = int(form, f);
      if (f === 'priority' && v !== null && (v < 1 || v > 3)) throw new Error('Priority is 1, 2 or 3');
      if (f === 'business_impact' && v !== null && (v < 1 || v > 5)) throw new Error('Business impact is 1 to 5');
      if ((f === 'priority' || f === 'business_impact') && v === null) continue;
      put(f, v);
    }
    if (form.has('est_founder_minutes') || form.has('est_engineering_minutes')) sets.push('estimate_provisional = false');
    if (form.has('target_release_id')) put('target_release_id', str(form, 'target_release_id'));
    if (form.has('security_present')) put('security_critical', form.get('security_critical') === 'on');
    if (!sets.length) return 'Nothing to save';
    await q(`update tasks set ${sets.join(', ')} where id = $1`, params);
    return 'Saved';
  });
}

export async function proposeEstimates(form: FormData) {
  await act(form, async (q) => {
    const [w] = await q<{ id: string }>(`select id from workspaces where key = $1`, [str(form, 'ws')]);
    if (!w) throw new Error('Product not found');
    const [{ n }] = await q<{ n: number }>(`select propose_estimates($1) n`, [w.id]);
    return n ? `Proposed provisional estimates for ${n} tasks. They're flagged until you confirm or correct them.` : 'Every eligible task already has an estimate';
  });
}

export async function confirmEstimate(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    await q(`update tasks set estimate_provisional = false where id = $1`, [t.id]);
    return 'Estimate confirmed';
  });
}

export async function setStatus(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const status = str(form, 'status');
    if (status === 'accepted' || status === 'released') throw new Error('Use Accept task (founder) or release verification for that status');
    await q(`update tasks set status = $2::task_status, blocked_reason = $3 where id = $1`, [t.id, status, status === 'blocked' ? str(form, 'blocked_reason') : null]);
    return 'Status updated';
  });
}

export async function acceptTask(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    await q(`insert into approvals (workspace_id, kind, subject_type, subject_id, decision, approver_id, authority, step_up_method, note)
      values ($1, 'founder_acceptance', 'task', $2, 'approved', auth.uid(), 'founder', 'mfa', $3)`, [t.workspace_id, t.id, str(form, 'note')]);
    await q(`update tasks set status = 'accepted' where id = $1`, [t.id]);
    return 'Accepted';
  });
}

export async function addDependency(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const [d] = await q<{ id: string }>(`select id from tasks where workspace_id = $1 and ref = $2`, [t.workspace_id, str(form, 'depends_on')?.toUpperCase()]);
    if (!d) throw new Error('No task with that ID in this product');
    await q(`insert into task_dependencies (workspace_id, task_id, depends_on_id) values ($1, $2, $3)`, [t.workspace_id, t.id, d.id]);
    return 'Dependency added';
  });
}

export async function removeDependency(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    await q(`delete from task_dependencies where task_id = $1 and depends_on_id = $2`, [t.id, str(form, 'depends_on_id')]);
    return 'Dependency removed';
  });
}

export async function addEvidence(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const summary = str(form, 'summary');
    if (!summary) throw new Error('Describe the evidence');
    const secrets = findSecrets(summary);
    if (secrets.length) throw new Error(`That looks like it contains ${secrets.join(', ')}. Remove it and try again.`);
    await q(`insert into evidence (workspace_id, task_id, kind, summary, url) values ($1, $2, $3, $4, $5)`,
      [t.workspace_id, t.id, str(form, 'kind'), summary, str(form, 'url')]);
    return 'Evidence added';
  });
}

export async function verifyEvidence(form: FormData) {
  await act(form, async (q) => {
    await q(`update evidence set verified_at = now() where id = $1 and verified_at is null`, [str(form, 'id')]);
    return 'Evidence verified';
  });
}

export async function addCodeRef(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const value = str(form, 'value');
    if (!value) throw new Error('Enter the branch, commit or pull request');
    await q(`insert into task_code_refs (workspace_id, task_id, kind, value, url, created_by) values ($1, $2, $3, $4, $5, auth.uid())`,
      [t.workspace_id, t.id, str(form, 'kind'), value, str(form, 'url')]);
    return 'Reference added';
  });
}

export async function generateAssignment(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const built = await buildAssignment(q, { taskId: t.id, agentId: String(form.get('agent_id')), recordIds: form.getAll('record').map(String) });
    const secrets = findSecrets(built.body);
    if (secrets.length) throw new Error(`Blocked: the assignment would contain ${secrets.join(', ')}. Remove it from the task or knowledge first.`);
    const [a] = await q<{ version: number }>(`insert into assignments (workspace_id, task_id, agent_id, template_id, version, body, context_manifest, content_hash)
      values ($1, $2, $3, $4, 0, $5, $6, '') returning version`, [t.workspace_id, t.id, built.agent.id, built.templateId, built.body, JSON.stringify(built.manifest)]);
    return String(a.version);
  }, (v) => `/studio/products/${str(form, 'ws')}/tasks/${str(form, 'ref')}/assign?v=${v}&ok=${encodeURIComponent('Assignment generated and saved')}`);
}

export async function markExported(form: FormData) {
  await act(form, async (q) => {
    await q(`update assignments set status = 'exported', exported_at = now() where id = $1 and status = 'generated'`, [str(form, 'id')]);
    return 'Marked as sent';
  });
}

export async function submitResult(form: FormData) {
  await act(form, async (q) => {
    const body = str(form, 'body');
    if (!body) throw new Error('Paste what the agent sent back');
    const secrets = findSecrets(body);
    if (secrets.length) throw new Error(`That result contains ${secrets.join(', ')}. Remove it before saving.`);
    await q(`insert into assignment_results (assignment_id, body, submitted_by) values ($1, $2, auth.uid())`, [str(form, 'id'), body]);
    return 'Result saved as unverified evidence on the task';
  });
}

// ---------- Knowledge ----------

export async function createKnowledge(form: FormData) {
  await act(form, async (q) => {
    const title = str(form, 'title'); const body = str(form, 'body');
    if (!title || !body) throw new Error('A record needs a title and content');
    const secrets = findSecrets(body);
    if (secrets.length) throw new Error(`Knowledge can't hold ${secrets.join(', ')}. Store secrets in the platform's secret manager instead.`);
    const scope = str(form, 'scope');
    const [rec] = await q<{ id: string }>(`insert into knowledge_records (workspace_id, category, title, source, sensitivity, created_by)
      values ((select id from workspaces where key = $1), $2, $3, $4, $5, auth.uid()) returning id`,
      [scope === 'studio' ? null : scope, str(form, 'category'), title, str(form, 'source'), str(form, 'sensitivity') ?? 'internal']);
    await q(`insert into knowledge_revisions (record_id, body, origin, status) values ($1, $2, $3, $4)`,
      [rec.id, body, str(form, 'origin') ?? 'founder', form.get('approve') === 'on' ? 'approved' : 'draft']);
    return rec.id;
  }, (id) => `/studio/knowledge/${id}?ok=${encodeURIComponent('Record created')}`);
}

export async function addRevision(form: FormData) {
  await act(form, async (q) => {
    const body = str(form, 'body');
    if (!body) throw new Error('The new revision is empty');
    const secrets = findSecrets(body);
    if (secrets.length) throw new Error(`Knowledge can't hold ${secrets.join(', ')}.`);
    await q(`insert into knowledge_revisions (record_id, body, origin, status) values ($1, $2, $3, 'draft')`, [str(form, 'record_id'), body, str(form, 'origin') ?? 'founder']);
    return 'Draft revision saved';
  });
}

export async function decideRevision(form: FormData) {
  await act(form, async (q) => {
    const decision = str(form, 'decision') === 'approve' ? 'approved' : 'rejected';
    const rows = await q(`update knowledge_revisions set status = $2::revision_status where id = $1 and status = 'draft' returning id`, [str(form, 'id'), decision]);
    if (!rows.length) throw new Error('Only drafts can be approved or rejected');
    return decision === 'approved' ? 'Revision approved; the previous one is superseded' : 'Revision rejected';
  });
}

// ---------- Releases ----------

export async function verifyRelease(form: FormData) {
  await act(form, async (q) => {
    const url = str(form, 'deployment_url');
    if (!url || !url.startsWith('https://')) throw new Error('Enter the https address you checked the deployment at');
    const [open] = await q<{ n: number }>(`select count(*)::int n from tasks where target_release_id = $1 and status not in ('accepted','released','deferred')`, [str(form, 'id')]);
    if (open.n > 0 && form.get('ship_with_open') !== 'on') throw new Error(`${open.n} task(s) in this release aren't accepted. Move them out, or confirm shipping with known limitations.`);
    await q(`update releases set status = 'released', released_at = now(), deployment_url = $2, deployment_verified_by = auth.uid(), deployment_verified_at = now(),
        known_limitations = coalesce($3, known_limitations) where id = $1`, [str(form, 'id'), url, str(form, 'known_limitations')]);
    await q(`update tasks set actual_release_id = $1 where target_release_id = $1 and status = 'accepted'`, [str(form, 'id')]);
    return 'Release verified and marked released';
  });
}

export async function updateRelease(form: FormData) {
  await act(form, async (q) => {
    await q(`update releases set changelog = $2, known_limitations = $3, target_date = $4 where id = $1`,
      [str(form, 'id'), str(form, 'changelog'), str(form, 'known_limitations'), str(form, 'target_date')]);
    return 'Release saved';
  });
}

// ---------- Settings ----------

export async function updateBranding(form: FormData) {
  await act(form, async (q) => {
    const name = str(form, 'studio_name');
    if (!name) throw new Error('The studio needs a name, even a working one');
    const logo = str(form, 'logo_url');
    if (logo && !logo.startsWith('https://')) throw new Error('Logo address must start with https://');
    const email = str(form, 'email_from_address');
    if (email && !/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) throw new Error('That sender address doesn’t look like an email address');
    const rows = await q(`update studio_settings set studio_name = $1, logo_url = $2, portal_name = coalesce($3, portal_name), email_from_name = $4,
        email_from_address = $5, email_domain = $6, updated_at = now() returning id`,
      [name, logo, str(form, 'portal_name'), str(form, 'email_from_name'), email, str(form, 'email_domain')]);
    if (!rows.length) throw new Error('Only the founder or an admin can change branding');
    return 'Branding saved';
  });
}

// ---------- Work taxonomy: criteria, refinement, defects ----------

export async function addCriterion(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const statement = str(form, 'statement');
    if (!statement) throw new Error('Write the criterion');
    await q(`insert into acceptance_criteria (workspace_id, task_id, position, statement)
      select $1, $2, coalesce(max(position), 0) + 1, $3 from acceptance_criteria where task_id = $2`, [t.workspace_id, t.id, statement]);
    return 'Criterion added';
  });
}

export async function decideCriterion(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const status = str(form, 'status');
    if (!['met', 'not_met', 'open'].includes(status ?? '')) throw new Error('Pick met, not met or open');
    const evidence = status === 'met' ? str(form, 'evidence_id') : null;
    if (status === 'met' && !evidence) throw new Error('Pick the verified evidence that shows this criterion is met');
    await q(`update acceptance_criteria set status = $3::criterion_status, evidence_id = $4 where id = $1 and task_id = $2`, [str(form, 'id'), t.id, status, evidence]);
    return status === 'met' ? 'Criterion met' : 'Criterion updated';
  });
}

// A draft becomes executable once it has acceptance criteria and an estimate.
export async function refineTask(form: FormData) {
  await act(form, async (q) => {
    const t = await taskByRef(q, form);
    const [c] = await q<{ crit: number; est: number | null; prov: boolean }>(`select (select count(*)::int from acceptance_criteria where task_id = t.id) crit, t.est_founder_minutes est, t.estimate_provisional prov from tasks t where t.id = $1`, [t.id]);
    if (!c.crit) throw new Error('Add at least one acceptance criterion first');
    if (c.est == null || c.prov) throw new Error('Set and confirm an estimate first');
    await q(`update tasks set needs_refinement = false where id = $1`, [t.id]);
    return 'Refined. This task can now be worked on';
  });
}

export async function reportDefect(form: FormData) {
  await act(form, async (q) => {
    const t = str(form, 'ref') ? await taskByRef(q, form) : null;
    const [ws] = await q<{ id: string }>(`select id from workspaces where key = $1`, [str(form, 'ws')]);
    if (!ws) throw new Error('Product not found');
    const title = str(form, 'title');
    if (!title) throw new Error('Name the defect');
    for (const k of ['steps', 'expected', 'actual']) { const s = findSecrets(str(form, k) ?? ''); if (s.length) throw new Error(`That looks like it contains ${s.join(', ')}. Remove it and try again.`); }
    const [d] = await q<{ ref: string }>(`insert into defects (workspace_id, ref, title, severity, steps, expected, actual, found_in_task_id, found_in_release_id)
      values ($1, '', $2, $3::defect_severity, $4, $5, $6, $7, (select target_release_id from tasks where id = $7)) returning ref`,
      [ws.id, title, str(form, 'severity') ?? 'medium', str(form, 'steps'), str(form, 'expected'), str(form, 'actual'), t?.id ?? null]);
    return `${d.ref} reported`;
  });
}

export async function updateDefect(form: FormData) {
  await act(form, async (q) => {
    const status = str(form, 'status');
    if ((status === 'resolved' || status === 'wont_fix') && !str(form, 'resolution')) {
      const [d] = await q<{ resolution: string | null }>(`select resolution from defects where id = $1`, [str(form, 'id')]);
      if (!d?.resolution) throw new Error('Closing a defect needs a resolution: say what fixed it or why it stays');
    }
    await q(`update defects set status = $2::defect_status, resolution = coalesce($3, resolution) where id = $1`, [str(form, 'id'), status, str(form, 'resolution')]);
    return status === 'resolved' ? 'Defect resolved' : 'Defect updated';
  });
}
