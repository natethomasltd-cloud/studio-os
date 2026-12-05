import Link from 'next/link';
import { notFound } from 'next/navigation';
import { studioQuery } from '@/lib/ctx';
import { getWorkspace, getTask, contextCandidates, listAgents } from '@/lib/data';
import { PageHeader, Panel, Button, Badge, Textarea, EmptyState, Notice } from '@/components/ui';
import { Flash } from '@/components/flash';
import { CopyButton, DownloadButton } from '@/components/copy-button';
import { generateAssignment, markExported, submitResult } from '../../../../../actions';

type Props = { params: Promise<{ key: string; ref: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };

const DEFAULT_ON = new Set(['decision', 'architecture_standard', 'security_standard', 'agent_instructions', 'founder_directive']);
const RECIPIENT_NOTE: Record<string, string> = {
  claude_code: 'Architecture and implementation',
  codex: 'Engineering, independent review, testing',
  overwatch_chatgpt: 'Strategic review and prompt preparation',
  custom: 'Any other tool',
};

export default async function AssignPage({ params, searchParams }: Props) {
  const { key, ref } = await params;
  const sp = await searchParams;
  const v = typeof sp.v === 'string' ? Number(sp.v) : null;
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const detail = await getTask(q, ws.id, ref);
    if (!detail) return null;
    const [candidates, agents] = await Promise.all([contextCandidates(q, ws.id), listAgents(q)]);
    const [current] = v ? await q<{ id: string; version: number; body: string; context_manifest: { title: string; revision: number; category: string; sensitivity: string; content_hash: string }[]; content_hash: string; status: string; created_at: string; agent: string; exported_at: string | null }>(
      `select a.id, a.version, a.body, a.context_manifest, a.content_hash, a.status, a.created_at, a.exported_at, g.name agent from assignments a join ai_agents g on g.id = a.agent_id where a.task_id = $1 and a.version = $2`, [detail.task.id, v]) : [];
    const results = current ? await q<{ id: string; body: string; created_at: string; who: string | null }>(
      `select r.id, r.body, r.created_at, p.display_name who from assignment_results r left join profiles p on p.id = r.submitted_by where r.assignment_id = $1 order by r.created_at desc`, [current.id]) : [];
    return { ws, ...detail, candidates, agents, current, results };
  });
  if (!data) notFound();
  const { task: t, candidates, agents, current, results, assignments } = data;
  const here = `/studio/products/${key}/tasks/${ref}/assign`;
  const hidden = (back: string) => <><input type="hidden" name="ws" value={key} /><input type="hidden" name="ref" value={ref} /><input type="hidden" name="back" value={back} /></>;
  const json = current ? JSON.stringify({ assignment: `${t.ref}.${current.version}`, recipient: current.agent, generated_at: current.created_at, content_sha256: current.content_hash, context: current.context_manifest, body: current.body }, null, 2) : '';

  return (
    <>
      <PageHeader title="Generate assignment" eyebrow={<Link href={`/studio/products/${key}/tasks/${ref}`} className="hover:text-ink"><span className="font-mono">{t.ref}</span> {t.title}</Link>}>
        Builds a complete brief from the task, its requirements and the approved knowledge you choose. Nothing is sent anywhere: you copy or download it, and paste the result back here.
      </PageHeader>
      <Flash searchParams={searchParams} />
      <div className="grid gap-5 p-6 lg:grid-cols-[360px_minmax(0,1fr)] lg:p-8">
        <form action={generateAssignment} className="space-y-5">
          {hidden(here)}
          <Panel title="Recipient">
            <fieldset className="space-y-2">
              {agents.map((a, i) => (
                <label key={a.id} className="flex cursor-pointer items-start gap-3 rounded-md border border-line p-2.5 has-[:checked]:border-accent has-[:checked]:bg-accent-soft">
                  <input type="radio" name="agent_id" value={a.id} defaultChecked={i === 0} className="mt-1 accent-[var(--accent)]" />
                  <span><span className="block text-sm font-medium">{a.name}</span><span className="block text-xs text-muted">{RECIPIENT_NOTE[a.recipient_kind] ?? a.description}</span></span>
                </label>
              ))}
            </fieldset>
          </Panel>
          <Panel title="Context to include">
            {candidates.length === 0 ? <p className="text-sm text-muted">No approved knowledge yet. <Link href="/studio/knowledge/new" className="text-accent">Add a record</Link>.</p> : (
              <fieldset className="space-y-1.5">
                {candidates.map(c => (
                  <label key={c.id} className="flex cursor-pointer items-start gap-2.5 rounded-md px-1.5 py-1 hover:bg-surface-2">
                    <input type="checkbox" name="record" value={c.id} defaultChecked={DEFAULT_ON.has(c.category) && c.sensitivity !== 'restricted'} className="mt-1 accent-[var(--accent)]" />
                    <span className="min-w-0 text-sm">
                      <span className="block font-medium">{c.title}</span>
                      <span className="block text-xs text-muted">{c.category.replace(/_/g, ' ')} · rev {c.revision} · {c.scope} · {Math.round(c.chars / 1000)}k chars
                        {c.sensitivity !== 'internal' && <> · <span className={c.sensitivity === 'restricted' ? 'text-danger' : 'text-warn'}>{c.sensitivity}</span></>}</span>
                    </span>
                  </label>
                ))}
              </fieldset>
            )}
            <p className="mt-3 text-xs text-faint">Only approved revisions are offered; drafts and AI-generated text never go out unapproved. Restricted records start unchecked. The assignment records exactly which revisions it used.</p>
          </Panel>
          <Button kind="primary" className="w-full">Generate assignment v{(assignments[0]?.version ?? 0) + 1}</Button>
        </form>

        <div className="min-w-0 space-y-5">
          {!current ? (
            assignments.length ? (
              <Panel title="Earlier assignments">
                <ul className="space-y-1.5 text-sm">{assignments.map(a => <li key={a.id}><Link href={`${here}?v=${a.version}`} className="hover:text-accent">v{a.version} · {a.agent} · {a.status.replace('_', ' ')}</Link></li>)}</ul>
              </Panel>
            ) : <EmptyState title="No assignment yet">Choose a recipient and the context on the left, then generate. Each version is saved with its exact context so you can trace what an agent was told.</EmptyState>
          ) : (
            <>
              <Panel title={`v${current.version} for ${current.agent}`} actions={<Badge tone={current.status === 'result_submitted' ? 'ok' : 'neutral'}>{current.status.replace('_', ' ')}</Badge>}>
                <div className="mb-3 flex flex-wrap gap-2">
                  <CopyButton text={current.body} label="Copy assignment" />
                  <DownloadButton text={current.body} filename={`${t.ref}-v${current.version}.md`} label="Download .md" />
                  <DownloadButton text={json} filename={`${t.ref}-v${current.version}.json`} label="Download .json" type="application/json" />
                  {current.status === 'generated' && <form action={markExported}>{hidden(`${here}?v=${current.version}`)}<input type="hidden" name="id" value={current.id} /><Button kind="ghost">Mark as sent</Button></form>}
                </div>
                <div className="mb-3 text-xs text-muted">
                  Context: {current.context_manifest.length ? current.context_manifest.map(c => `${c.title} (rev ${c.revision})`).join(', ') : 'none'} · sha256 {current.content_hash.slice(0, 12)}…
                </div>
                <pre className="max-h-[560px] overflow-auto whitespace-pre-wrap break-words rounded-md border border-line bg-surface-2 p-4 font-mono text-[12.5px] leading-relaxed">{current.body}</pre>
              </Panel>
              <Panel title="What came back">
                <Notice tone="info">A pasted result becomes unverified evidence on the task. It never completes the task: someone still verifies it and you still accept it.</Notice>
                <form action={submitResult} className="mt-3 space-y-2">
                  {hidden(`${here}?v=${current.version}`)}<input type="hidden" name="id" value={current.id} />
                  <Textarea name="body" rows={6} placeholder="Paste the agent's report: summary, branch, commits, test output." required aria-label="Agent result" />
                  <Button>Save result</Button>
                </form>
                {results.length > 0 && (
                  <ul className="mt-4 space-y-3">{results.map(r => (
                    <li key={r.id} className="rounded-md border border-line p-3 text-sm"><div className="mb-1 text-xs text-muted">{r.who} · {new Date(r.created_at).toLocaleString()}</div><p className="whitespace-pre-wrap break-words">{r.body}</p></li>))}</ul>
                )}
              </Panel>
            </>
          )}
        </div>
      </div>
    </>
  );
}
