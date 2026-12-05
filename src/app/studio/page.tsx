import Link from 'next/link';
import { studioCtx, studioQuery } from '@/lib/ctx';
import { getWorkspace, listTasks, listReleases, blockedTasks, needsEstimate } from '@/lib/data';
import { PageHeader, Panel, StatusBadge, PriorityMark, ButtonLink, EmptyState, Minutes } from '@/components/ui';

export const metadata = { title: 'Home' };

export default async function Home() {
  const { me } = await studioCtx();
  const data = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, 'SOS');
    if (!ws) return null;
    const [review, building, blocked, releases, unestimated, unverified] = await Promise.all([
      listTasks(q, ws.id, { status: 'review' }).then(async r => [...r, ...(await listTasks(q, ws.id, { status: 'testing' }))]),
      listTasks(q, ws.id, { status: 'in_development' }),
      blockedTasks(q, ws.id),
      listReleases(q, ws.id),
      needsEstimate(q, ws.id),
      q<{ n: number }>(`select count(*)::int n from evidence e join tasks t on t.id = e.task_id where t.workspace_id = $1 and e.verified_at is null`, [ws.id]).then(r => r[0].n),
    ]);
    return { ws, review, building, blocked, releases, unestimated, unverified };
  });
  const firstName = (me.display_name ?? '').split(' ')[0];
  if (!data) return <div className="p-8"><EmptyState title="No product workspace yet">Load the seed to create the Studio OS product.</EmptyState></div>;
  const s1 = data.releases.find(r => r.version === '0.1.0');

  return (
    <>
      <PageHeader title={firstName ? `Morning brief, ${firstName}` : 'Home'} eyebrow="Command Center">
        What needs you, what&apos;s moving, and what&apos;s stuck. Customer lifecycle panels join this page from R1.
      </PageHeader>
      <div className="grid gap-5 p-6 lg:grid-cols-3 lg:p-8">
        <div className="space-y-5 lg:col-span-2">
          <Panel title={`Requires your attention · ${data.review.length + (data.unverified > 0 ? 1 : 0)}`} padded={false}>
            {data.review.length === 0 && data.unverified === 0
              ? <div className="p-4"><EmptyState title="Nothing waiting on you">Tasks land here when they reach Review or Testing, or when evidence needs verifying.</EmptyState></div>
              : <ul className="divide-y divide-line">
                  {data.review.map(t => (
                    <li key={t.id} className="flex items-center gap-3 px-4 py-2.5">
                      <PriorityMark p={t.priority} />
                      <Link href={`/studio/products/SOS/tasks/${t.ref}`} className="min-w-0 flex-1 truncate text-sm hover:text-accent"><span className="font-mono text-xs text-muted">{t.ref}</span> {t.title}</Link>
                      <StatusBadge status={t.status} />
                      <span className="hidden text-xs text-muted sm:block">Review the evidence, then accept</span>
                    </li>
                  ))}
                  {data.unverified > 0 && (
                    <li className="flex items-center gap-3 px-4 py-2.5 text-sm">
                      <span className="flex-1">{data.unverified} piece{data.unverified > 1 ? 's' : ''} of evidence not yet verified</span>
                      <Link href="/studio/products/SOS?status=open" className="text-xs text-accent">Open backlog</Link>
                    </li>
                  )}
                </ul>}
          </Panel>
          <Panel title="Stuck" padded={false}>
            {data.blocked.length === 0 ? <div className="p-4 text-sm text-muted">Nothing blocked.</div> : (
              <ul className="divide-y divide-line">
                {data.blocked.map(t => (
                  <li key={t.ref} className="flex items-start gap-3 px-4 py-2.5 text-sm">
                    <Link href={`/studio/products/SOS/tasks/${t.ref}`} className="min-w-0 flex-1 hover:text-accent"><span className="font-mono text-xs text-muted">{t.ref}</span> {t.title}
                      <span className="block text-xs text-muted">{t.status === 'blocked' ? t.blocked_reason : `Waiting on ${t.open_dependencies} unfinished task${t.open_dependencies > 1 ? 's' : ''}`}</span></Link>
                    <StatusBadge status={t.status} />
                  </li>
                ))}
              </ul>
            )}
          </Panel>
          <Panel title={`In development · ${data.building.length}`} padded={false}>
            {data.building.length === 0 ? <div className="p-4 text-sm text-muted">Nothing in development right now.</div> : (
              <ul className="divide-y divide-line">
                {data.building.map(t => (
                  <li key={t.id} className="flex items-center gap-3 px-4 py-2.5 text-sm">
                    <Link href={`/studio/products/SOS/tasks/${t.ref}`} className="min-w-0 flex-1 truncate hover:text-accent"><span className="font-mono text-xs text-muted">{t.ref}</span> {t.title}</Link>
                    <span className="text-xs text-muted">eng <Minutes m={t.est_engineering_minutes} /></span>
                  </li>
                ))}
              </ul>
            )}
          </Panel>
        </div>
        <div className="space-y-5">
          <Panel title="Got a few minutes?">
            <p className="mb-3 text-sm text-muted">Pick your time and get work that fits it, with blocked work left out.</p>
            <div className="grid grid-cols-3 gap-2">
              {[15, 30, 60, 120, 240].map(m => <ButtonLink key={m} href={`/studio/products/SOS/available-time?m=${m}`}>{m < 60 ? `${m} min` : `${m / 60} h`}</ButtonLink>)}
              <ButtonLink href="/studio/products/SOS/available-time" kind="ghost">Custom</ButtonLink>
            </div>
            {data.unestimated > 0 && <p className="mt-3 text-xs text-muted">{data.unestimated} ready tasks have no time estimate, so they can&apos;t be recommended yet.</p>}
          </Panel>
          {s1 && (
            <Panel title="Release 0.1.0 · S1 Self-hosting">
              <div className="text-2xl font-semibold tabular-nums">{s1.done}<span className="text-base font-normal text-muted"> of {s1.total} accepted</span></div>
              <div className="mt-2 h-1.5 overflow-hidden rounded-full bg-surface-3" role="img" aria-label={`${s1.done} of ${s1.total} accepted`}>
                <div className="h-full bg-ok" style={{ width: `${s1.total ? (s1.done / s1.total) * 100 : 0}%` }} />
              </div>
              <p className="mt-2 text-xs text-muted">Progress counts only tasks you&apos;ve accepted with verified evidence.</p>
              <Link href="/studio/products/SOS/releases" className="mt-2 inline-block text-xs text-accent">All releases</Link>
            </Panel>
          )}
        </div>
      </div>
    </>
  );
}
