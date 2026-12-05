import 'server-only';
import { readFileSync } from 'node:fs';
import { join } from 'node:path';
import type { Query } from './db';

// Builds a recipient-specific assignment from a task and the knowledge the founder chose to include.
// The output is plain Markdown plus a manifest of the exact knowledge revisions used.

const SECRET_PATTERNS: [RegExp, string][] = [
  [/\bsk-[A-Za-z0-9_-]{16,}/, 'an API key (sk-…)'],
  [/\bsk-ant-[A-Za-z0-9_-]{16,}/, 'an Anthropic API key'],
  [/\bgh[pousr]_[A-Za-z0-9]{20,}/, 'a GitHub token'],
  [/\bAKIA[0-9A-Z]{16}\b/, 'an AWS access key'],
  [/-----BEGIN [A-Z ]*PRIVATE KEY-----/, 'a private key'],
  [/\b(password|passwd|secret|api_key)\s*[:=]\s*\S{6,}/i, 'a password or secret assignment'],
  [/\bpostgres(ql)?:\/\/[^\s:]+:[^\s@]+@/, 'a database URL with a password'],
];

export function findSecrets(text: string): string[] {
  return SECRET_PATTERNS.filter(([re]) => re.test(text)).map(([, what]) => what);
}

function template(kind: string): string {
  const file = ['claude_code', 'codex', 'overwatch_chatgpt', 'custom'].includes(kind) ? kind : 'custom';
  return readFileSync(join(process.cwd(), 'prompts/templates', `${file}.md`), 'utf8');
}

export type ContextItem = { record_id: string; revision_id: string; revision: number; title: string; category: string; sensitivity: string; content_hash: string };

export async function buildAssignment(q: Query, opts: { taskId: string; agentId: string; recordIds: string[] }) {
  const [task] = await q<Record<string, any>>(`select t.*, w.name product_name, w.key product_key from tasks t join workspaces w on w.id = t.workspace_id where t.id = $1`, [opts.taskId]);
  if (!task) throw new Error('Task not found');
  const [agent] = await q<{ id: string; name: string; recipient_kind: string }>(`select id, name, recipient_kind::text from ai_agents where id = $1 and active`, [opts.agentId]);
  if (!agent) throw new Error('Choose a recipient');
  const [tpl] = await q<{ id: string; body: string }>(`select id, body from prompt_templates where recipient_kind = $1 and active order by version desc limit 1`, [agent.recipient_kind]);

  const requirements = await q<{ ref: string; title: string; source_doc: string; source_line: number }>(
    `select r.ref, r.title, r.source_doc, r.source_line from task_requirements tr join requirements r on r.id = tr.requirement_id where tr.task_id = $1 order by r.ref`, [task.id]);
  const deps = await q<{ ref: string; title: string; status: string }>(
    `select p.ref, p.title, p.status::text from task_dependencies d join tasks p on p.id = d.depends_on_id where d.task_id = $1 order by p.ref`, [task.id]);
  const knowledge = opts.recordIds.length ? await q<{ id: string; title: string; category: string; sensitivity: string; revision_id: string; revision: number; body: string; content_hash: string }>(
    `select id, title, category::text, sensitivity::text, revision_id, revision, body, content_hash from knowledge_current where id = any($1::uuid[]) and revision_id is not null order by category, title`, [opts.recordIds]) : [];

  const context = knowledge.length
    ? knowledge.map(k => `### ${k.title}\n_${k.category.replace(/_/g, ' ')} · revision ${k.revision} · approved · ${k.sensitivity}_\n\n${k.body.trim()}`).join('\n\n---\n\n')
    : '_No knowledge records included._';

  const version = ((await q<{ n: number }>(`select coalesce(max(version), 0)::int + 1 n from assignments where task_id = $1`, [task.id]))[0]?.n) ?? 1;
  const vars: Record<string, string> = {
    assignment_ref: `${task.ref}.${version}`,
    task_ref: task.ref,
    task_title: task.title,
    product_name: task.product_name,
    task_module: task.module ?? '—',
    task_priority: String(task.priority),
    security_flag: task.security_critical ? ' · **Security-critical**' : '',
    task_description: task.description?.trim() || '_No description yet._',
    task_justification: task.business_justification?.trim() || '_Not written yet._',
    acceptance_criteria: task.acceptance_criteria?.trim() || '_No acceptance criteria yet. Propose them before building._',
    requirements: requirements.length
      ? requirements.map(r => `- \`${r.ref}\` ${r.title} _(${r.source_doc}:${r.source_line})_`).join('\n')
      : '_No linked requirements._',
    dependencies: deps.length ? deps.map(d => `- ${d.ref} ${d.title} — ${d.status.replace('_', ' ')}`).join('\n') : '_None._',
    context,
    repository: 'natethomasltd-cloud/studio-os',
    branch_suggestion: `${task.ref.toLowerCase()}-${task.title.toLowerCase().replace(/[^a-z0-9]+/g, '-').slice(0, 40).replace(/-+$/, '')}`,
  };
  const body = (tpl?.body ?? template(agent.recipient_kind)).replace(/\{\{(\w+)\}\}/g, (_, k) => vars[k] ?? '');
  const manifest: ContextItem[] = knowledge.map(k => ({ record_id: k.id, revision_id: k.revision_id, revision: k.revision, title: k.title, category: k.category, sensitivity: k.sensitivity, content_hash: k.content_hash }));
  return { task, agent, templateId: tpl?.id ?? null, body, manifest, version };
}
