import Link from 'next/link';
import { notFound } from 'next/navigation';
import { studioCtx, studioQuery } from '@/lib/ctx';
import { getKnowledge } from '@/lib/data';
import { PageHeader, Panel, Badge, Button, Textarea, Select, Field } from '@/components/ui';
import { Flash } from '@/components/flash';
import { addRevision, decideRevision } from '../../actions';
import { categoryLabel } from '../categories';

type Props = { params: Promise<{ id: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };

const originLabel: Record<string, string> = { founder: 'Written by founder', staff: 'Written by staff', ai_generated: 'AI-generated', imported: 'Imported' };

export default async function KnowledgeRecord({ params, searchParams }: Props) {
  const { id } = await params;
  if (!/^[0-9a-f-]{36}$/.test(id)) notFound();
  const { me } = await studioCtx();
  const data = await studioQuery((q) => getKnowledge(q, id));
  if (!data) notFound();
  const { record, revisions } = data;
  const current = revisions.find(r => r.status === 'approved');
  const canApprove = me.role === 'founder' || me.role === 'studio_admin';
  const here = `/studio/knowledge/${id}`;

  return (
    <>
      <PageHeader title={record.title} eyebrow={<Link href="/studio/knowledge" className="hover:text-ink">Knowledge Core</Link>}>
        <span className="flex flex-wrap items-center gap-2">{categoryLabel(record.category)} · {record.workspace_key ?? 'Studio-wide'}
          <Badge tone={record.sensitivity === 'restricted' ? 'danger' : record.sensitivity === 'confidential' ? 'warn' : 'neutral'}>{record.sensitivity}</Badge>
          {record.source && <span>· {record.source}</span>}</span>
      </PageHeader>
      <Flash searchParams={searchParams} />
      <div className="grid gap-5 p-6 lg:grid-cols-[minmax(0,1fr)_340px] lg:p-8">
        <div className="space-y-5">
          {revisions.filter(r => r.status === 'draft').map(d => (
            <Panel key={d.id} title={`Draft revision ${d.revision}`} actions={<Badge tone={d.origin === 'ai_generated' ? 'warn' : 'info'}>{originLabel[d.origin]}</Badge>}>
              <pre className="max-h-96 overflow-auto whitespace-pre-wrap break-words font-mono text-[12.5px] leading-relaxed">{d.body}</pre>
              {canApprove ? (
                <div className="mt-3 flex gap-2">
                  <form action={decideRevision}><input type="hidden" name="id" value={d.id} /><input type="hidden" name="decision" value="approve" /><input type="hidden" name="back" value={here} /><Button kind="primary">Approve revision {d.revision}</Button></form>
                  <form action={decideRevision}><input type="hidden" name="id" value={d.id} /><input type="hidden" name="decision" value="reject" /><input type="hidden" name="back" value={here} /><Button kind="danger">Reject</Button></form>
                </div>
              ) : <p className="mt-3 text-xs text-muted">Waiting for founder or admin approval.</p>}
            </Panel>
          ))}
          <Panel title={current ? `Approved text · revision ${current.revision}` : 'No approved text yet'} actions={current && <Badge tone="ok">Authoritative</Badge>}>
            {current ? <pre className="max-h-[640px] overflow-auto whitespace-pre-wrap break-words font-mono text-[12.5px] leading-relaxed">{current.body}</pre>
              : <p className="text-sm text-muted">Agents receive nothing from this record until a revision is approved.</p>}
          </Panel>
          <Panel title="New revision">
            <form action={addRevision} className="space-y-2">
              <input type="hidden" name="record_id" value={id} /><input type="hidden" name="back" value={here} />
              <Textarea name="body" rows={10} defaultValue={current?.body ?? ''} className="font-mono text-[13px]" aria-label="Revision content" />
              <div className="flex items-end gap-2">
                <Field label="Where it came from"><Select name="origin"><option value="founder">Written by me</option><option value="staff">Written by staff</option><option value="ai_generated">AI-generated</option><option value="imported">Imported</option></Select></Field>
                <Button>Save as draft</Button>
              </div>
            </form>
          </Panel>
        </div>
        <Panel title="History">
          <ol className="space-y-3 text-sm">{revisions.map(r => (
            <li key={r.id}>
              <div className="flex items-center gap-2"><span className="font-mono text-xs">rev {r.revision}</span>
                <Badge tone={r.status === 'approved' ? 'ok' : r.status === 'draft' ? 'info' : r.status === 'rejected' ? 'danger' : 'neutral'}>{r.status}</Badge></div>
              <div className="text-xs text-muted">{originLabel[r.origin]} · {r.author ?? 'seed'} · {new Date(r.created_at).toLocaleDateString()}</div>
              {r.approved_at && <div className="text-xs text-muted">Approved by {r.approver ?? 'founder'} {new Date(r.approved_at).toLocaleDateString()}</div>}
              <div className="font-mono text-[11px] text-faint">sha256 {r.content_hash.slice(0, 16)}…</div>
            </li>))}</ol>
        </Panel>
      </div>
    </>
  );
}
