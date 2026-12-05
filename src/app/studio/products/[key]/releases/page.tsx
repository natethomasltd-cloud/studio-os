import Link from 'next/link';
import { notFound } from 'next/navigation';
import { studioQuery } from '@/lib/ctx';
import { getWorkspace, listReleases } from '@/lib/data';
import { PageHeader, Panel, Badge, Button, Input, Textarea, Field } from '@/components/ui';
import { Flash } from '@/components/flash';
import { verifyRelease, updateRelease } from '../../../actions';

type Props = { params: Promise<{ key: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };
export const metadata = { title: 'Releases' };

export default async function Releases({ params, searchParams }: Props) {
  const { key } = await params;
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const releases = await listReleases(q, ws.id);
    const accepted = await q<{ release_id: string; ref: string; title: string }>(`select target_release_id release_id, ref, title from tasks where workspace_id = $1 and status in ('accepted','released') order by ref`, [ws.id]);
    return { ws, releases, accepted };
  });
  if (!data) notFound();
  const here = `/studio/products/${key}/releases`;

  return (
    <>
      <PageHeader title="Releases" eyebrow="Product Development">
        A release is marked released only after a person checks the live deployment. Agent reports never release anything.
      </PageHeader>
      <Flash searchParams={searchParams} />
      <div className="space-y-5 p-6 lg:p-8">
        {data.releases.map(r => {
          const done = data.accepted.filter(a => a.release_id === r.id);
          return (
            <Panel key={r.id} title={<span className="flex items-center gap-2"><span className="font-mono">{r.version === 'later' ? 'Later' : r.version}</span> {r.name}</span>}
              actions={<Badge tone={r.status === 'released' ? 'ok' : r.status === 'in_progress' ? 'accent' : 'neutral'}>{r.status.replace('_', ' ')}</Badge>}>
              <div className="grid gap-5 lg:grid-cols-[220px_1fr]">
                <div>
                  <div className="text-2xl font-semibold tabular-nums">{r.done}<span className="text-sm font-normal text-muted"> / {r.total} accepted</span></div>
                  <div className="mt-2 h-1.5 overflow-hidden rounded-full bg-surface-3"><div className="h-full bg-ok" style={{ width: `${r.total ? (r.done / r.total) * 100 : 0}%` }} /></div>
                  <Link href={`/studio/products/${key}?release=${r.version}&status=`} className="mt-2 inline-block text-xs text-accent">{r.open} open task{r.open === 1 ? '' : 's'}</Link>
                  {r.deployment_verified_at && <p className="mt-2 text-xs text-muted">Verified {new Date(r.deployment_verified_at).toLocaleDateString()} at <a href={r.deployment_url ?? '#'} className="text-accent">{r.deployment_url}</a></p>}
                </div>
                <div className="space-y-4">
                  <div>
                    <div className="mb-1 text-xs font-medium text-muted">Completed features</div>
                    {done.length === 0 ? <p className="text-sm text-faint">None accepted yet.</p> : <ul className="text-sm">{done.map(d => <li key={d.ref}><span className="font-mono text-xs text-muted">{d.ref}</span> {d.title}</li>)}</ul>}
                  </div>
                  {r.version !== 'later' && (
                    <form action={updateRelease} className="grid gap-2 md:grid-cols-2">
                      <input type="hidden" name="id" value={r.id} /><input type="hidden" name="back" value={here} />
                      <Field label="Changelog"><Textarea name="changelog" rows={3} defaultValue={r.changelog ?? ''} /></Field>
                      <Field label="Known limitations"><Textarea name="known_limitations" rows={3} defaultValue={r.known_limitations ?? ''} /></Field>
                      <Field label="Target date"><Input type="date" name="target_date" defaultValue={r.target_date ?? ''} /></Field>
                      <div className="flex items-end"><Button>Save</Button></div>
                    </form>
                  )}
                  {r.status !== 'released' && r.version !== 'later' && (
                    <details className="rounded-md border border-line">
                      <summary className="cursor-pointer px-3 py-2 text-sm font-medium">Verify deployment and release</summary>
                      <form action={verifyRelease} className="space-y-2 border-t border-line p-3">
                        <input type="hidden" name="id" value={r.id} /><input type="hidden" name="back" value={here} />
                        <Field label="Where you checked it" hint="The https address of the live deployment you opened yourself."><Input name="deployment_url" placeholder="https://" required /></Field>
                        <label className="flex items-center gap-2 text-sm"><input type="checkbox" name="ship_with_open" className="accent-[var(--accent)]" /> Ship with open tasks listed as known limitations</label>
                        <Button kind="primary">Mark released</Button>
                      </form>
                    </details>
                  )}
                </div>
              </div>
            </Panel>
          );
        })}
      </div>
    </>
  );
}
