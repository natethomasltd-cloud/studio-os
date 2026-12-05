import Link from 'next/link';
import { notFound } from 'next/navigation';
import { Compass, Code2, FlaskConical, Puzzle, Layers, FileText, History, Inbox, PlugZap, Check } from 'lucide-react';
import type { LucideIcon } from 'lucide-react';
import { studioQuery } from '@/lib/ctx';
import { getWorkspace, getTask, contextCandidates, listAgents } from '@/lib/data';
import { Bento, Cell, Pill } from '@/components/cells';
import { Button, Textarea, Notice, cx } from '@/components/ui';
import { Flash } from '@/components/flash';
import { CopyButton, DownloadButton } from '@/components/copy-button';
import { ContextPicker } from '@/components/context-picker';
import { categoryLabel } from '../../../../../knowledge/categories';
import { generateAssignment, markExported, submitResult } from '../../../../../actions';

type Props = { params: Promise<{ key: string; ref: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };

const DEFAULT_ON = new Set(['decision', 'architecture_standard', 'security_standard', 'agent_instructions', 'founder_directive']);
const RECIPIENT: Record<string, { icon: LucideIcon; role: string }> = {
  claude_code: { icon: Code2, role: 'Architecture and implementation' },
  codex: { icon: FlaskConical, role: 'Engineering, independent review, testing' },
  overwatch_chatgpt: { icon: Compass, role: 'Strategic review and prompt preparation' },
  custom: { icon: Puzzle, role: 'Any other tool' },
};

export const metadata = { title: 'Assignment builder' };

export default async function AssignmentBuilder({ params, searchParams }: Props) {
  const { key, ref } = await params;
  const sp = await searchParams;
  const v = typeof sp.v === 'string' ? Number(sp.v) : null;
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const detail = await getTask(q, ws.id, ref);
    if (!detail) return null;
    const [candidates, agents] = await Promise.all([contextCandidates(q, ws.id), listAgents(q)]);
    const [current] = v ? await q<{ id: string; version: number; body: string; context_manifest: { title: string; revision: number; category: string; sensitivity: string; content_hash: string }[]; content_hash: string; status: string; created_at: string; agent: string; recipient_kind: string; exported_at: string | null }>(
      `select a.id, a.version, a.body, a.context_manifest, a.content_hash, a.status, a.created_at, a.exported_at, g.name agent, g.recipient_kind::text from assignments a join ai_agents g on g.id = a.agent_id where a.task_id = $1 and a.version = $2`, [detail.task.id, v]) : [];
    const results = current ? await q<{ id: string; body: string; created_at: string; who: string | null }>(
      `select r.id, r.body, r.created_at, p.display_name who from assignment_results r left join profiles p on p.id = r.submitted_by where r.assignment_id = $1 order by r.created_at desc`, [current.id]) : [];
    return { ws, ...detail, candidates, agents, current, results };
  });
  if (!data) notFound();
  const { task: t, candidates, agents, current, results, assignments } = data;
  const here = `/studio/products/${key}/tasks/${ref}/assign`;
  const H = (back: string) => <><input type="hidden" name="ws" value={key} /><input type="hidden" name="ref" value={ref} /><input type="hidden" name="back" value={back} /></>;
  const json = current ? JSON.stringify({ assignment: `${t.ref}.${current.version}`, recipient: current.agent, generated_at: current.created_at, content_sha256: current.content_hash, context: current.context_manifest, body: current.body }, null, 2) : '';
  const nextV = (assignments[0]?.version ?? 0) + 1;

  return (
    <>
      <header className="px-5 pt-6 pb-4 lg:px-8 lg:pt-8">
        <Link href={`/studio/products/${key}/tasks/${ref}`} className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint hover:text-ink">Assignment builder · <span className="font-mono normal-case tracking-normal">{t.ref}</span></Link>
        <h1 className="mt-1 max-w-4xl font-display text-[26px] font-semibold leading-tight tracking-[-0.015em]">{t.title}</h1>
        <p className="mt-1 max-w-3xl text-[13px] text-muted">Choose who it&apos;s for and what they need to know. Studio OS writes the brief from the task, its requirements and the approved knowledge you pick, and saves every version with the exact context it used.</p>
      </header>
      <Flash searchParams={searchParams} />
      <div className="px-3 lg:px-6">
        <Bento>
          <form action={generateAssignment} className="contents">
            {H(here)}
            <Cell span={{ md: 6, xl: 12 }} icon={Layers} eyebrow="Step 1" title="Recipient">
              <div className="grid gap-2 sm:grid-cols-2 xl:grid-cols-4">
                {agents.map((a, i) => {
                  const r = RECIPIENT[a.recipient_kind] ?? RECIPIENT.custom;
                  const Icon = r.icon;
                  return (
                    <label key={a.id} className="group relative cursor-pointer">
                      <input type="radio" name="agent_id" value={a.id} defaultChecked={current ? current.agent === a.name : i === 0} className="peer sr-only" />
                      <span className="flex h-full items-start gap-3 rounded-lg border border-line bg-surface-2 p-3.5 transition-colors group-hover:border-line-strong peer-checked:border-accent peer-checked:bg-accent-soft peer-focus-visible:ring-2 peer-focus-visible:ring-[var(--ring)]">
                        <span className="grid h-9 w-9 shrink-0 place-items-center rounded-md bg-surface-3 text-accent"><Icon size={18} strokeWidth={1.75} /></span>
                        <span className="min-w-0"><span className="block text-[13px] font-semibold">{a.name}</span><span className="block text-xs text-muted">{r.role}</span></span>
                      </span>
                    </label>
                  );
                })}
              </div>
            </Cell>
            <Cell span={{ md: 6, xl: 8 }} icon={FileText} eyebrow="Step 2" title="Context">
              {candidates.length === 0 ? <p className="text-sm text-muted">No approved knowledge yet. <Link href="/studio/knowledge/new" className="text-accent">Add a record</Link>.</p> : (
                <ContextPicker items={candidates.map(c => ({ id: c.id, title: c.title, category: c.category, categoryLabel: categoryLabel(c.category), sensitivity: c.sensitivity, revision: c.revision, chars: c.chars, scope: c.scope, defaultOn: DEFAULT_ON.has(c.category) && c.sensitivity !== 'restricted' }))} />
              )}
              <p className="mt-3 text-[11px] text-faint">Only approved revisions are offered. Drafts and AI-generated text never go out unapproved, restricted records start unticked, and anything that looks like a key or password blocks the assignment.</p>
            </Cell>
            <Cell span={{ md: 6, xl: 4 }} icon={Check} eyebrow="Step 3" title="Generate">
              <ul className="space-y-1.5 text-[13px] text-muted">
                <li>Task objective, justification and acceptance criteria</li>
                <li>{t.requirement_count} linked requirement{t.requirement_count === 1 ? '' : 's'} with source lines</li>
                <li>Dependencies and their status</li>
                <li>Recipient-specific rules and report format</li>
              </ul>
              <Button kind="primary" className="mt-4 h-10 w-full">Generate assignment v{nextV}</Button>
              <div className="mt-4 flex items-start gap-2.5 rounded-lg border border-dashed border-line px-3 py-2.5 text-[11.5px] text-faint">
                <PlugZap size={14} className="mt-0.5 shrink-0" />
                <span>Delivery is manual for now: copy or download, then paste the result back. Direct sending to OpenAI and Anthropic is in the backlog and needs a paid API you approve.</span>
              </div>
            </Cell>
          </form>

          {current && (
            <Cell span={{ md: 6, xl: 8 }} icon={FileText} eyebrow={`Version ${current.version}`} title={`For ${current.agent}`}
              action={<Pill tone={current.status === 'result_submitted' ? 'ok' : current.status === 'exported' ? 'accent' : 'neutral'}>{current.status.replace('_', ' ')}</Pill>}>
              <div className="flex flex-wrap items-center gap-2">
                <CopyButton text={current.body} label="Copy assignment" />
                <DownloadButton text={current.body} filename={`${t.ref}-v${current.version}.md`} label="Markdown" />
                <DownloadButton text={json} filename={`${t.ref}-v${current.version}.json`} label="JSON" type="application/json" />
                {current.status === 'generated' && <form action={markExported}>{H(`${here}?v=${current.version}`)}<input type="hidden" name="id" value={current.id} /><Button kind="ghost">Mark as sent</Button></form>}
              </div>
              <div className="mt-3 flex flex-wrap gap-1.5">
                {current.context_manifest.length ? current.context_manifest.map(c => <Pill key={c.title}>{c.title} · rev {c.revision}</Pill>) : <Pill>No knowledge context</Pill>}
                <span className="ml-auto font-mono text-[11px] text-faint" title="SHA-256 of the assignment text">sha256 {current.content_hash.slice(0, 12)}</span>
              </div>
              <pre className="mt-3 max-h-[560px] overflow-auto whitespace-pre-wrap break-words rounded-lg border border-line bg-surface-2 p-4 font-mono text-[12.5px] leading-relaxed text-ink">{current.body}</pre>
            </Cell>
          )}

          <div className={cx('flex flex-col gap-3', current ? 'md:col-span-6 xl:col-span-4' : 'md:col-span-6 xl:col-span-12')}>
            <Cell icon={History} title={`Revision history · ${assignments.length}`}>
              {assignments.length === 0 ? <p className="text-[13px] text-muted">No versions yet. Each one you generate is kept, frozen, with its context.</p> : (
                <ol className="space-y-1">{assignments.map(a => (
                  <li key={a.id}><Link href={`${here}?v=${a.version}`} className={cx('flex items-center gap-3 rounded-lg px-2 py-1.5', current?.version === a.version ? 'bg-accent-soft' : 'hover:bg-surface-2')}>
                    <span className="font-display text-sm font-semibold">v{a.version}</span><span className="min-w-0 flex-1 truncate text-[13px]">{a.agent}</span>
                    <span className="text-[11px] text-faint">{a.status.replace('_', ' ')}</span></Link></li>))}</ol>
              )}
            </Cell>
            {current && (
              <Cell icon={Inbox} title="What came back">
                <Notice tone="info">A pasted result is saved as unverified evidence on the task. It never completes the task.</Notice>
                <form action={submitResult} className="mt-3 space-y-2">
                  {H(`${here}?v=${current.version}`)}<input type="hidden" name="id" value={current.id} />
                  <Textarea name="body" rows={5} placeholder="Paste the agent's report: summary, branch, commits, test output." required aria-label="Agent result" />
                  <Button>Save result</Button>
                </form>
                {results.length > 0 && (
                  <ul className="mt-3 space-y-2">{results.map(r => (
                    <li key={r.id} className="well px-3 py-2.5 text-[13px]"><div className="mb-1 text-[11px] text-faint">{r.who} · {new Date(r.created_at).toLocaleString('en-US', { dateStyle: 'medium', timeStyle: 'short' })}</div><p className="line-clamp-6 whitespace-pre-wrap break-words">{r.body}</p></li>))}</ul>
                )}
              </Cell>
            )}
          </div>
        </Bento>
      </div>
    </>
  );
}
