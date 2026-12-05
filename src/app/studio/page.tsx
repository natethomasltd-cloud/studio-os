import Link from 'next/link';
import { Rocket, Clock3, Activity, ListChecks, Map, OctagonAlert, Bot, CalendarDays, History, Wallet, Eye, ShieldCheck, FileCheck2, Palette, KeyRound, Filter, Users, Receipt, CalendarClock, LifeBuoy, LineChart } from 'lucide-react';
import { studioCtx, studioQuery } from '@/lib/ctx';
import { getWorkspace, releaseSummary, statusCounts, coverage, blockedTasks, recommend, pendingKnowledge, unverifiedEvidence, assignmentActivity, recentActivity, ago, listTasks } from '@/lib/data';
import { COMMAND_CENTER } from '@/lib/layouts';
import { Bento, Cell, Metric, Ring, Legend, ReleaseTrack, ActionQueue, ActivityFeed, Dot, Pill, STATUS_COLOR, type QueueItem, type Segment } from '@/components/cells';
import { EmptyState, cx } from '@/components/ui';
import { TimeTiles } from '@/components/time-tiles';

export const metadata = { title: 'Command Center' };
const TZ = process.env.STUDIO_TIMEZONE ?? 'America/New_York';

export default async function CommandCenter() {
  const { me } = await studioCtx();
  const d = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, 'SOS');
    if (!ws) return null;
    const [releases, counts, cov, blocked, best, drafts, unverified, agents, activity, review] = await Promise.all([
      releaseSummary(q, ws.id), statusCounts(q, ws.id), coverage(q, ws.id), blockedTasks(q, ws.id), recommend(q, ws.id, 30),
      pendingKnowledge(q), unverifiedEvidence(q, ws.id), assignmentActivity(q), recentActivity(q, 9),
      listTasks(q, ws.id, { status: 'review' }).then(async r => [...r, ...(await listTasks(q, ws.id, { status: 'testing' }))]),
    ]);
    return { ws, releases, counts, cov, blocked, best: best[0] ?? null, drafts, unverified, agents, activity, review };
  });
  if (!d) return <div className="p-8"><EmptyState title="No product workspace yet">Load the seed to create the Studio OS product.</EmptyState></div>;

  const s1 = d.releases.find(r => r.version === '0.1.0');
  const bs = s1?.by_status ?? {};
  const accepted = (bs.accepted ?? 0) + (bs.released ?? 0);
  const inReview = (bs.review ?? 0) + (bs.testing ?? 0);
  const segs: Segment[] = [
    { label: 'Accepted', value: accepted, color: 'var(--ok)' },
    { label: 'Review and testing', value: inReview, color: 'var(--warn)' },
    { label: 'In development', value: bs.in_development ?? 0, color: 'var(--accent)' },
    { label: 'Blocked', value: bs.blocked ?? 0, color: 'var(--danger)' },
    { label: 'Not started', value: (bs.backlog ?? 0) + (bs.ready ?? 0), color: 'var(--surface-3)' },
  ];
  const totalOpen = Object.entries(d.counts).filter(([s]) => !['accepted', 'released', 'deferred'].includes(s)).reduce((a, [, n]) => a + n, 0);
  const waitingOnYou = (d.counts.review ?? 0) + (d.counts.testing ?? 0);
  const blockedCount = d.blocked.length;

  const actions: QueueItem[] = [];
  const s17 = d.blocked.find(b => b.ref === 'S1-17');
  if (s17) actions.push({ key: 's17', icon: KeyRound, title: 'Create free Supabase and Vercel accounts', meta: 'Unblocks the preview link and real sign-in (S1-17, S1-08)', href: '/studio/products/SOS/tasks/S1-17', cta: 'Open', tone: 'danger' });
  const design = d.review.find(t => t.ref === 'S1-07');
  if (design) actions.push({ key: 'design', icon: Palette, title: 'Approve the design system', meta: 'Review the component gallery on desktop and phone', href: '/studio/gallery', cta: 'Review' });
  for (const t of d.review.filter(t => t.ref !== 'S1-07').slice(0, 5)) {
    const ev = d.unverified.find(u => u.ref === t.ref);
    actions.push({ key: t.ref, icon: ev ? Eye : FileCheck2, title: `${t.ref} ${t.title}`, meta: ev ? `${ev.n} report${ev.n > 1 ? 's' : ''} to verify, then accept` : 'Review, then accept', href: `/studio/products/SOS/tasks/${t.ref}`, cta: 'Review', tone: 'warn' });
  }
  const moreReview = Math.max(0, d.review.filter(t => t.ref !== 'S1-07').length - 5);
  for (const k of d.drafts.slice(0, 2)) actions.push({ key: k.id, icon: ShieldCheck, title: `Knowledge draft: ${k.title}`, meta: `Revision ${k.revision} · ${k.origin === 'ai_generated' ? 'AI-generated' : 'needs approval'}`, href: `/studio/knowledge/${k.id}`, cta: 'Approve' });

  const stops = d.releases.filter(r => r.version !== 'later').map(r => {
    const b = r.by_status ?? {};
    return { key: r.name.split(' ')[0], label: r.name.split(' ').slice(1).join(' ').replace(/:.*/, ''), sub: `${r.total} tasks`, done: (b.accepted ?? 0) + (b.released ?? 0), total: r.total, status: r.status, href: `/studio/products/SOS?view=board&release=${r.version}` };
  });
  const later = d.releases.find(r => r.version === 'later');
  const dated = d.releases.filter(r => r.target_date).sort((a, b) => String(a.target_date).localeCompare(String(b.target_date)));
  const today = new Intl.DateTimeFormat('en-US', { weekday: 'long', month: 'long', day: 'numeric', timeZone: TZ }).format(new Date());
  const first = (me.display_name ?? '').replace(/\s*\(.*\)/, '').split(' ')[0];

  const cells: Record<string, React.ReactNode> = {
    release: (
      <Cell key="release" span={COMMAND_CENTER[0].span} icon={Rocket} eyebrow="Active release" title={`${d.ws.name} ${s1?.version ?? ''} · S1 Self-hosting`} href="/studio/products/SOS">
        <div className="flex flex-wrap items-center gap-6 pt-2">
          <Ring segments={segs} label={`${accepted} of ${s1?.total ?? 0} accepted`} center={<div><div className="font-display text-3xl font-semibold tabular">{inReview}</div><div className="text-[10px] font-semibold uppercase tracking-[0.08em] text-faint">in review</div></div>} />
          <div className="min-w-[180px] flex-1"><Legend segments={segs} /></div>
        </div>
        <div className="mt-4 flex items-center justify-between border-t border-line pt-3 text-xs text-muted">
          <span><span className="tabular text-ink">{accepted}</span> of {s1?.total ?? 0} accepted</span>
          <span>Accepted means verified evidence and your sign-off</span>
        </div>
      </Cell>
    ),
    time: (
      <Cell key="time" span={COMMAND_CENTER[1].span} icon={Clock3} title="Available Time" href="/studio/products/SOS/available-time">
        <p className="mb-3 text-[13px] text-muted">How long do you have?</p>
        <TimeTiles base="/studio/products/SOS/available-time" compact />
        {d.best && (
          <Link href={`/studio/products/SOS/tasks/${d.best.ref}`} className="mt-3 block rounded-lg border border-accent/40 bg-accent-soft px-3 py-2.5 hover:border-accent">
            <div className="text-[10.5px] font-semibold uppercase tracking-[0.08em] text-accent">Best fit for 30 min</div>
            <div className="mt-0.5 truncate text-[13px] font-medium"><span className="font-mono text-xs text-muted">{d.best.ref}</span> {d.best.title}</div>
          </Link>
        )}
      </Cell>
    ),
    pulse: (
      <Cell key="pulse" span={COMMAND_CENTER[2].span} icon={Activity} title="Pulse">
        <div className="grid flex-1 grid-rows-3 gap-2">
          {[
            [d.cov.total.toLocaleString(), 'Requirements tracked', `${d.cov.accepted} delivered and accepted`, '/studio/products/SOS?view=list&status='],
            [waitingOnYou, 'Waiting on your review', 'Review and testing', '/studio/products/SOS?view=list&status=review'],
            [blockedCount, 'Blocked or waiting', `${totalOpen} open tasks in all`, '/studio/products/SOS/available-time'],
          ].map(([v, l, s, h]) => (
            <Link key={String(l)} href={String(h)} className="well flex items-center gap-3 px-3 py-2 hover:bg-surface-3">
              <span className="font-display text-2xl font-semibold tabular">{v}</span>
              <span className="min-w-0 leading-tight"><span className="block text-[13px] text-ink">{l}</span><span className="block truncate text-[11px] text-faint">{s}</span></span>
            </Link>
          ))}
        </div>
      </Cell>
    ),
    actions: (
      <Cell key="actions" span={COMMAND_CENTER[3].span} icon={ListChecks} eyebrow="Founder" title={`Action center · ${actions.length + moreReview}`}>
        <ActionQueue items={actions} empty="Nothing is waiting on you." />
        {moreReview > 0 && <Link href="/studio/products/SOS?view=board&release=0.1.0" className="mt-2 px-1 text-xs text-accent">+ {moreReview} more in review on the board →</Link>}
      </Cell>
    ),
    roadmap: (
      <Cell key="roadmap" span={COMMAND_CENTER[4].span} icon={Map} title="Release roadmap" href="/studio/products/SOS/releases">
        <div className="pt-2"><ReleaseTrack stops={stops} current="S1" /></div>
        {later && <p className="mt-3 text-xs text-faint">{later.total} more tasks parked in Later, including native AI and integrations.</p>}
      </Cell>
    ),
    blocked: (
      <Cell key="blocked" span={COMMAND_CENTER[5].span} icon={OctagonAlert} title={`Blocked work · ${blockedCount}`} tone={blockedCount ? 'danger' : undefined}>
        {d.blocked.length === 0 ? <p className="text-sm text-muted">Nothing blocked.</p> : (
          <ul className="space-y-1.5">{d.blocked.slice(0, 5).map(b => (
            <li key={b.ref}><Link href={`/studio/products/SOS/tasks/${b.ref}`} className="flex items-start gap-2.5 rounded-md px-1 py-1 hover:bg-surface-2">
              <span className="mt-1.5"><Dot color={b.status === 'blocked' ? 'var(--danger)' : 'var(--warn)'} /></span>
              <span className="min-w-0 flex-1 text-[13px]"><span className="font-mono text-[11px] text-muted">{b.ref}</span> {b.title}
                <span className="block text-xs text-faint">{b.status === 'blocked' ? b.blocked_reason : `Waiting on ${b.open_dependencies} unfinished task${b.open_dependencies > 1 ? 's' : ''}`}</span></span>
            </Link></li>))}</ul>
        )}
      </Cell>
    ),
    agents: (
      <Cell key="agents" span={COMMAND_CENTER[6].span} icon={Bot} eyebrow="Intelligence" title="Agents and assignments">
        <ul className="space-y-2">{d.agents.agents.map(a => (
          <li key={a.id} className="well flex items-center gap-3 px-3 py-2">
            <span className="grid h-7 w-7 place-items-center rounded-md bg-surface-3 font-display text-[11px] font-bold">{a.name.slice(0, 2).toUpperCase()}</span>
            <span className="min-w-0 flex-1"><span className="block text-[13px] font-medium">{a.name}</span>
              <span className="block text-[11px] text-faint">{a.total ? `${a.waiting} out · ${a.returned} back${a.last_at ? ` · ${ago(a.last_at)}` : ''}` : 'No assignments yet'}</span></span>
            <Pill>Manual</Pill>
          </li>))}</ul>
        <p className="mt-2.5 text-[11px] text-faint">Assignments go out by copy or download. Native OpenAI and Anthropic connections are in the backlog and need a paid API you approve.</p>
      </Cell>
    ),
    milestones: (
      <Cell key="milestones" span={COMMAND_CENTER[7].span} icon={CalendarDays} title="Upcoming milestones" href="/studio/products/SOS/releases">
        {dated.length === 0 ? (
          <div className="well px-3 py-3 text-[13px] text-muted">No target dates set yet. Add them on <Link href="/studio/products/SOS/releases" className="text-accent">Releases</Link> and they&apos;ll count down here.</div>
        ) : (
          <ul className="space-y-2">{dated.slice(0, 4).map(r => {
            const days = Math.ceil((new Date(String(r.target_date)).getTime() - Date.now()) / 864e5);
            return <li key={r.id} className="flex items-center gap-3"><span className="well grid h-11 w-11 place-items-center font-display text-sm font-semibold tabular">{days < 0 ? 'late' : `${days}d`}</span><span className="text-[13px]">{r.version} {r.name}<span className="block text-xs text-faint">{new Date(String(r.target_date)).toLocaleDateString('en-US', { month: 'short', day: 'numeric', timeZone: 'UTC' })}</span></span></li>;
          })}</ul>
        )}
      </Cell>
    ),
    activity: (
      <Cell key="activity" span={COMMAND_CENTER[8].span} icon={History} title="Recent activity">
        <ActivityFeed items={d.activity.map(a => ({ key: a.key, when: ago(a.at), tone: a.tone, text: a.href ? <Link href={a.href} className="hover:text-accent">{a.text}</Link> : a.text }))}
          empty="Activity shows up here as you and your agents work." />
      </Cell>
    ),
    commercial: (
      <Cell key="commercial" span={COMMAND_CENTER[9].span} icon={Wallet} eyebrow="Reserved" title="Commercial cells">
        <div className="grid grid-cols-2 gap-2 sm:grid-cols-3 xl:grid-cols-6">
          {([[Filter, 'Sales pipeline', 'R1'], [Users, 'Active customers', 'R1'], [LineChart, 'Revenue', 'R2'], [Receipt, 'Outstanding payments', 'R2'], [CalendarClock, 'Meetings', 'R1'], [LifeBuoy, 'Warranties and renewals', 'R4']] as const).map(([Icon, l, r]) => (
            <div key={l} className="rounded-lg border border-dashed border-line px-3 py-3">
              <Icon size={15} className="text-faint" aria-hidden /><div className="mt-2 text-[13px] text-muted">{l}</div><div className="text-[11px] text-faint">Arrives in {r}</div>
            </div>
          ))}
        </div>
        <p className="mt-2.5 text-[11px] text-faint">These fill with real numbers when the customer lifecycle ships. Nothing here is estimated or sample data.</p>
      </Cell>
    ),
  };

  return (
    <>
      <header className="px-5 pt-6 pb-4 lg:px-8 lg:pt-8">
        <div className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">{today}</div>
        <h1 className="mt-1 font-display text-[28px] font-semibold tracking-[-0.015em]">{first ? `Good to see you, ${first}.` : 'Command Center'}</h1>
        <p className="mt-1 text-[13px] text-muted">
          {waitingOnYou > 0 ? <><span className="text-ink">{waitingOnYou} tasks</span> are waiting on your review</> : 'Nothing waiting on your review'}
          {blockedCount > 0 && <> · <span className="text-ink">{blockedCount}</span> blocked or waiting</>}.
        </p>
      </header>
      <div className={cx('px-3 lg:px-6')}>
        <Bento>{COMMAND_CENTER.map(c => cells[c.id])}</Bento>
      </div>
    </>
  );
}
