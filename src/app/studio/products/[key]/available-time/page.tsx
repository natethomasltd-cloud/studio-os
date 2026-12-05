import Link from 'next/link';
import { notFound } from 'next/navigation';
import { Sparkles, GitBranch, Timer, OctagonAlert, ListOrdered, ArrowRight, Wand2 } from 'lucide-react';
import { studioCtx, studioQuery } from '@/lib/ctx';
import { getWorkspace, recommend, needsEstimate, blockedTasks, provisionalCount, dependents, type Rec } from '@/lib/data';
import { Bento, Cell, Pill, Impact, TimeSplit, Dot, SecurityFlag } from '@/components/cells';
import { ButtonLink, Button, Input, EmptyState, cx } from '@/components/ui';
import { TimeTiles, TIME_CHOICES } from '@/components/time-tiles';
import { Flash } from '@/components/flash';
import { proposeEstimates } from '../../../actions';

type Props = { params: Promise<{ key: string }>; searchParams: Promise<Record<string, string | string[] | undefined>> };
export const metadata = { title: 'Available Time' };

const fmt = (m: number) => m === 0 ? 'no time' : m < 60 ? `${m} min` : `${Math.floor(m / 60)} h${m % 60 ? ` ${m % 60} min` : ''}`;

// Fill the founder's time with the highest-scoring work that fits, in order. Agent-only work (0 min) rides along.
function plan(recs: Rec[], budget: number) {
  let left = budget; const picked: Rec[] = [];
  for (const r of recs) { if (r.est_founder_minutes <= left) { picked.push(r); left -= r.est_founder_minutes; } if (picked.length >= 5) break; }
  return { picked, left };
}

export default async function AvailableTime({ params, searchParams }: Props) {
  const { key } = await params;
  const sp = await searchParams;
  const raw = typeof sp.m === 'string' ? Number(sp.m) : null;
  const minutes = raw && Number.isFinite(raw) && raw > 0 && raw <= 24 * 60 ? Math.round(raw) : null;
  const { me } = await studioCtx();
  const d = await studioQuery(async (q) => {
    const ws = await getWorkspace(q, key);
    if (!ws) return null;
    const [recs, unestimated, blocked, provisional] = await Promise.all([minutes ? recommend(q, ws.id, minutes, 20) : Promise.resolve([] as Rec[]), needsEstimate(q, ws.id), blockedTasks(q, ws.id), provisionalCount(q, ws.id)]);
    const unblocks = await dependents(q, recs.slice(0, 1).map(r => r.task_id));
    return { ws, recs, unestimated, blocked, provisional, unblocks };
  });
  if (!d) notFound();
  const base = `/studio/products/${key}`;
  const best = d.recs[0];
  const { picked, left } = minutes ? plan(d.recs, minutes) : { picked: [], left: 0 };
  const canPropose = me.role === 'founder' || me.role === 'studio_admin';
  const custom = minutes && !TIME_CHOICES.some(([c]) => c === minutes) ? minutes : '';
  const review = best && ['review', 'testing'].includes(best.status);

  return (
    <>
      <header className="px-5 pt-6 pb-4 lg:px-8 lg:pt-8">
        <div className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">Available Time</div>
        <h1 className="mt-1 font-display text-[30px] font-semibold tracking-[-0.02em]">Make the time count.</h1>
        <p className="mt-1 max-w-2xl text-[13px] text-muted">Pick how long you have. Studio OS hands you the work that fits, skips anything blocked or waiting, and puts what unblocks the most first.</p>
      </header>
      <Flash searchParams={searchParams} />
      <div className="space-y-3 px-3 lg:px-6">
        <section className="cell p-4">
          <div className="grid gap-3 lg:grid-cols-[1fr_220px]">
            <TimeTiles base={`${base}/available-time`} selected={minutes} />
            <form className={cx('flex flex-col justify-center gap-1.5 rounded-lg border px-3 py-2.5', custom ? 'border-accent bg-accent-soft' : 'border-line bg-surface-2')}>
              <label htmlFor="custom-m" className="text-xs text-muted">Custom, in minutes</label>
              <div className="flex gap-2"><Input id="custom-m" name="m" inputMode="numeric" defaultValue={custom} placeholder="45" /><Button>Go</Button></div>
            </form>
          </div>
        </section>

        {!minutes ? (
          <EmptyState title="Pick your time above">You&apos;ll get the single best next action, a plan that fills your time, and why each one was chosen.</EmptyState>
        ) : !best ? (
          <EmptyState title={`Nothing ready fits in ${fmt(minutes)}`}>Try a longer block, or propose provisional estimates below so more work can be recommended.</EmptyState>
        ) : (
          <Bento>
            <Cell span={{ md: 6, xl: 8 }} tone="accent" icon={Sparkles} eyebrow="Recommended next action" padded={false}>
              <div className="px-5 pt-2 pb-5">
                <div className="flex flex-wrap items-center gap-2 text-xs text-muted">
                  <span className="font-mono">{best.ref}</span>{best.module && <><span>·</span><span>{best.module}</span></>}
                  {best.security_critical && <SecurityFlag />}{best.estimate_provisional && <Pill tone="warn">Provisional estimate</Pill>}
                </div>
                <h2 className="mt-1.5 font-display text-[22px] font-semibold leading-snug tracking-[-0.01em]">{best.title}</h2>
                <div className="mt-3 flex flex-wrap gap-1.5">
                  {best.reason.split(' · ').filter(Boolean).map(r => <Pill key={r} tone="accent">{r}</Pill>)}
                </div>
                <div className="mt-4 grid gap-3 md:grid-cols-2">
                  <TimeSplit founder={best.est_founder_minutes} engineering={best.est_engineering_minutes} provisional={best.estimate_provisional} />
                  <div className="grid grid-cols-2 gap-2">
                    <div className="well px-3 py-2.5"><div className="text-[11px] text-muted">Business impact</div><div className="mt-2"><Impact value={best.business_impact} /></div></div>
                    <div className="well px-3 py-2.5"><div className="text-[11px] text-muted">Leaves you</div><div className="font-display text-xl font-semibold tabular">{fmt(minutes - best.est_founder_minutes)}</div></div>
                  </div>
                </div>
                {(d.unblocks[best.task_id] ?? []).length > 0 && (
                  <div className="mt-4">
                    <div className="mb-1.5 text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">Finishing it unblocks</div>
                    <div className="flex flex-wrap gap-1.5">{d.unblocks[best.task_id].map(u => (
                      <Link key={u.ref} href={`${base}/tasks/${u.ref}`} className="rounded-md border border-line bg-surface-2 px-2 py-1 text-xs hover:border-accent/60"><span className="font-mono text-muted">{u.ref}</span> {u.title}</Link>))}</div>
                  </div>
                )}
                <div className="mt-5 flex flex-wrap gap-2">
                  <ButtonLink href={review ? `${base}/tasks/${best.ref}` : `${base}/tasks/${best.ref}/assign`} kind="primary" className="h-10 px-5">
                    {review ? 'Start the review' : 'Generate assignment'} <ArrowRight size={15} />
                  </ButtonLink>
                  <ButtonLink href={`${base}/tasks/${best.ref}`} kind="ghost" className="h-10">Open task</ButtonLink>
                </div>
              </div>
            </Cell>

            <Cell span={{ md: 6, xl: 4 }} icon={ListOrdered} title={`Your ${fmt(minutes)}, planned`}>
              <ol className="space-y-1.5">
                {picked.map((r, i) => (
                  <li key={r.task_id}><Link href={`${base}/tasks/${r.ref}`} className="flex items-center gap-3 rounded-lg px-1 py-1.5 hover:bg-surface-2">
                    <span className={cx('grid h-6 w-6 shrink-0 place-items-center rounded-full text-[11px] font-semibold tabular', i === 0 ? 'bg-accent text-accent-fg' : 'bg-surface-3 text-muted')}>{i + 1}</span>
                    <span className="min-w-0 flex-1"><span className="block truncate text-[13px]">{r.title}</span><span className="block text-[11px] text-faint"><span className="font-mono">{r.ref}</span> · {r.est_founder_minutes ? fmt(r.est_founder_minutes) : 'agent work only'}{r.estimate_provisional ? ' · provisional' : ''}</span></span>
                  </Link></li>
                ))}
              </ol>
              <div className="mt-auto border-t border-line pt-3">
                <div className="flex h-2 gap-[2px] overflow-hidden rounded-full bg-surface-3" role="img" aria-label={`${minutes - left} of ${minutes} minutes planned`}>
                  {picked.filter(p => p.est_founder_minutes > 0).map((p, i) => <div key={p.task_id} style={{ width: `${(p.est_founder_minutes / minutes) * 100}%`, background: i === 0 ? 'var(--accent)' : 'var(--info)' }} />)}
                </div>
                <div className="mt-1.5 flex justify-between text-[11px] text-faint"><span>{fmt(minutes - left)} planned</span><span>{fmt(left)} spare</span></div>
              </div>
            </Cell>

            {d.recs.length > 1 && (
              <Cell span={{ md: 6, xl: 12 }} icon={Timer} title="Also fits">
                <div className="grid gap-2 sm:grid-cols-2 xl:grid-cols-4">
                  {d.recs.slice(1, 9).map(r => (
                    <Link key={r.task_id} href={`${base}/tasks/${r.ref}`} className="rounded-lg border border-line bg-surface-2 p-3 hover:border-accent/50">
                      <div className="flex items-center gap-1.5 text-[11px] text-muted"><span className="font-mono">{r.ref}</span>{r.estimate_provisional && <Pill tone="warn">provisional</Pill>}<span className="ml-auto tabular">{r.est_founder_minutes ? fmt(r.est_founder_minutes) : 'agent'}</span></div>
                      <div className="mt-1 line-clamp-2 text-[13px] font-medium leading-snug">{r.title}</div>
                      <div className="mt-2 line-clamp-1 text-[11px] text-faint">{r.reason || `P${r.priority}`}</div>
                    </Link>
                  ))}
                </div>
              </Cell>
            )}
          </Bento>
        )}

        <Bento>
          <Cell span={{ md: 3, xl: 6 }} icon={OctagonAlert} title={`Not offered: blocked or waiting · ${d.blocked.length}`}>
            {d.blocked.length === 0 ? <p className="text-sm text-muted">Nothing estimated is blocked.</p> : (
              <ul className="space-y-1">{d.blocked.map(b => (
                <li key={b.ref}><Link href={`${base}/tasks/${b.ref}`} className="flex items-center gap-2.5 rounded-md px-1 py-1 hover:bg-surface-2">
                  <Dot color={b.status === 'blocked' ? 'var(--danger)' : 'var(--warn)'} /><span className="font-mono text-[11px] text-muted">{b.ref}</span><span className="min-w-0 flex-1 truncate text-[13px]">{b.title}</span>
                  <span className="shrink-0 text-[11px] text-faint">{b.status === 'blocked' ? 'blocked' : `waits on ${b.open_dependencies}`}</span></Link></li>))}</ul>
            )}
          </Cell>
          <Cell span={{ md: 3, xl: 6 }} icon={Wand2} title="Estimates">
            <div className="flex items-end gap-6">
              <div><div className="font-display text-[34px] font-semibold leading-none tabular">{d.unestimated}</div><div className="mt-1.5 text-xs text-muted">Ready tasks with no estimate</div></div>
              <div><div className="font-display text-[34px] font-semibold leading-none tabular text-warn">{d.provisional}</div><div className="mt-1.5 text-xs text-muted">Provisional, awaiting your check</div></div>
            </div>
            <p className="mt-3 text-xs text-faint">Unestimated work can&apos;t be recommended. Studio OS can propose rough numbers from each task&apos;s size and risk. They stay marked provisional until you save a real estimate on the task.</p>
            <div className="mt-3 flex flex-wrap gap-2">
              {canPropose && d.unestimated > 0 && (
                <form action={proposeEstimates}><input type="hidden" name="ws" value={key} /><input type="hidden" name="back" value={`${base}/available-time${minutes ? `?m=${minutes}` : ''}`} /><Button kind="primary"><Wand2 size={14} />Propose provisional estimates</Button></form>
              )}
              {d.provisional > 0 && <ButtonLink href={`${base}?view=list&provisional=1&status=`}><GitBranch size={14} />Review provisional estimates</ButtonLink>}
            </div>
          </Cell>
        </Bento>
      </div>
    </>
  );
}
