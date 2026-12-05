import Link from 'next/link';
import { notFound } from 'next/navigation';
import { studioQuery } from '@/lib/ctx';
import { getWorkspace, recommend, needsEstimate, blockedTasks } from '@/lib/data';
import { PageHeader, Panel, ButtonLink, Input, Button, StatusBadge, Minutes, EmptyState, Badge } from '@/components/ui';

type Props = { params: Promise<{ key: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };
const CHOICES = [[15, '15 min'], [30, '30 min'], [60, '1 hour'], [120, '2 hours'], [240, '4 hours']] as const;

export const metadata = { title: 'Available Time' };

export default async function AvailableTime({ params, searchParams }: Props) {
  const { key } = await params;
  const sp = await searchParams;
  const raw = typeof sp.m === 'string' ? Number(sp.m) : null;
  const minutes = raw && Number.isFinite(raw) && raw > 0 && raw <= 24 * 60 ? Math.round(raw) : null;
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const [recs, unestimated, blocked] = await Promise.all([minutes ? recommend(q, ws.id, minutes) : Promise.resolve([]), needsEstimate(q, ws.id), blockedTasks(q, ws.id)]);
    return { ws, recs, unestimated, blocked };
  });
  if (!data) notFound();

  return (
    <>
      <PageHeader title="How much time do you have?" eyebrow="Product Development">
        Recommendations fit your time, skip anything blocked or waiting on other work, and rank by priority, impact, what they unblock and whether they&apos;re waiting on your review.
      </PageHeader>
      <div className="space-y-5 p-6 lg:p-8">
        <div className="flex flex-wrap items-end gap-2">
          {CHOICES.map(([m, l]) => <ButtonLink key={m} href={`?m=${m}`} kind={minutes === m ? 'primary' : 'secondary'} className="min-w-24">{l}</ButtonLink>)}
          <form className="flex items-end gap-2">
            <label className="block"><span className="mb-1 block text-xs font-medium text-muted">Custom (minutes)</span><Input name="m" inputMode="numeric" className="w-28" defaultValue={minutes && !CHOICES.some(([c]) => c === minutes) ? minutes : ''} /></label>
            <Button>Go</Button>
          </form>
        </div>

        {minutes === null ? (
          <EmptyState title="Pick your time">You&apos;ll get up to eight tasks that fit, each one a click from a ready-to-send assignment.</EmptyState>
        ) : data.recs.length === 0 ? (
          <EmptyState title={`Nothing ready fits in ${minutes} minutes`}>
            Try a longer block, or estimate a few tasks so they can be recommended.
          </EmptyState>
        ) : (
          <div className="grid gap-3 md:grid-cols-2">
            {data.recs.map((r, i) => (
              <Panel key={r.task_id} className={i === 0 ? 'border-accent' : ''}>
                <div className="flex items-start justify-between gap-3">
                  <div className="min-w-0">
                    <div className="mb-1 flex items-center gap-2 text-xs text-muted"><span className="font-mono">{r.ref}</span>{i === 0 && <Badge tone="accent">Best fit</Badge>}<StatusBadge status={r.status} /></div>
                    <Link href={`/studio/products/${key}/tasks/${r.ref}`} className="block font-medium hover:text-accent">{r.title}</Link>
                    <p className="mt-1 text-xs text-muted">{r.reason}</p>
                  </div>
                </div>
                <dl className="mt-3 grid grid-cols-2 gap-2 rounded-md bg-surface-2 p-2.5 text-xs">
                  <div><dt className="text-muted">Your time</dt><dd className="text-sm font-semibold">{r.est_founder_minutes === 0 ? "None" : <Minutes m={r.est_founder_minutes} />}</dd></div>
                  <div><dt className="text-muted">Engineering (agent)</dt><dd className="text-sm font-semibold"><Minutes m={r.est_engineering_minutes} /></dd></div>
                </dl>
                <div className="mt-3 flex gap-2">
                  <ButtonLink href={`/studio/products/${key}/tasks/${r.ref}/assign`} kind="primary">Generate assignment</ButtonLink>
                  <ButtonLink href={`/studio/products/${key}/tasks/${r.ref}`} kind="ghost">Open task</ButtonLink>
                </div>
              </Panel>
            ))}
          </div>
        )}

        <div className="grid gap-5 md:grid-cols-2">
          <Panel title="Not offered: blocked or waiting">
            {data.blocked.length === 0 ? <p className="text-sm text-muted">Nothing estimated is blocked.</p> : (
              <ul className="space-y-1.5 text-sm">{data.blocked.map(b => (
                <li key={b.ref}><Link href={`/studio/products/${key}/tasks/${b.ref}`} className="hover:text-accent"><span className="font-mono text-xs text-muted">{b.ref}</span> {b.title}</Link>
                  <div className="text-xs text-muted">{b.status === 'blocked' ? b.blocked_reason : `Waiting on ${b.open_dependencies} unfinished task${b.open_dependencies > 1 ? 's' : ''}`}</div></li>))}</ul>
            )}
          </Panel>
          <Panel title="Needs an estimate">
            <p className="text-sm text-muted">{data.unestimated} ready task{data.unestimated === 1 ? '' : 's'} can&apos;t be recommended because nobody has estimated your time on {data.unestimated === 1 ? 'it' : 'them'}. Estimating a few is a good 15-minute job.</p>
            <ButtonLink href={`/studio/products/${key}?ready=1&release=0.2.0`} className="mt-3">Open ready R1 tasks</ButtonLink>
          </Panel>
        </div>
      </div>
    </>
  );
}
