import Link from 'next/link';
import { notFound } from 'next/navigation';
import { Boxes, Target, Map, Sparkles, Eye, GitBranch, History, LayoutGrid, Columns3, List, Plus, Database, Code2, Library, ShieldCheck, Palette, Shapes, Layers } from 'lucide-react';
import type { LucideIcon } from 'lucide-react';
import { studioQuery } from '@/lib/ctx';
import { getWorkspace, listTasks, taskFacets, releaseSummary, moduleSummary, coverage, recommend, recentActivity, ago, statusCounts, traceSummary, listDefects, type TaskFilter, type TaskRow } from '@/lib/data';
import { PRODUCT_OVERVIEW } from '@/lib/layouts';
import { Bento, Cell, Ring, Bar, ReleaseTrack, ActivityFeed, Dot, Pill, StackedBar, STATUS_COLOR, Impact, type Segment } from '@/components/cells';
import { Table, Th, Td, StatusBadge, PriorityMark, Badge, Minutes, Select, Input, Button, EmptyState, Field, Textarea, STATUS_LABEL, cx } from '@/components/ui';
import { Flash } from '@/components/flash';
import { createTask } from '../../actions';

type SP = Promise<Record<string, string | string[] | undefined>>;
const MODULE_ICON: Record<string, LucideIcon> = {
  Platform: Database, 'Product Development': Code2, 'Knowledge Core': Library, Security: ShieldCheck, 'Design system': Palette,
  'Shell and navigation': Shapes,
};

export default async function ProductWorkspace({ params, searchParams }: { params: Promise<{ key: string }>; searchParams: SP }) {
  const { key } = await params;
  const sp = await searchParams;
  const s = (k: string) => (typeof sp[k] === 'string' && sp[k] ? (sp[k] as string) : undefined);
  const view = s('view') ?? 'overview';
  const ws = await studioQuery((q) => getWorkspace(q, key));
  if (!ws) notFound();
  const base = `/studio/products/${key}`;

  const tabs = [['overview', 'Overview', LayoutGrid], ['board', 'Board', Columns3], ['list', 'List', List]] as const;
  return (
    <>
      <header className="flex flex-wrap items-end justify-between gap-4 px-5 pt-6 pb-4 lg:px-8 lg:pt-8">
        <div>
          <div className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">Product Development</div>
          <h1 className="mt-1 font-display text-[28px] font-semibold tracking-[-0.015em]">{ws.name}</h1>
        </div>
        <nav aria-label="Views" className="flex rounded-lg border border-line bg-surface p-0.5">
          {tabs.map(([v, label, Icon]) => (
            <Link key={v} href={v === 'overview' ? base : `${base}?view=${v}`} aria-current={view === v ? 'page' : undefined}
              className={cx('flex h-8 items-center gap-1.5 rounded-md px-3 text-[13px]', view === v ? 'bg-surface-3 font-medium text-ink' : 'text-muted hover:text-ink')}>
              <Icon size={14} aria-hidden />{label}
            </Link>
          ))}
        </nav>
      </header>
      <Flash searchParams={searchParams} />
      <div className="px-3 lg:px-6">
        {view === 'board' ? <Board wsId={ws.id} base={base} release={s('release') ?? '0.1.0'} />
          : view === 'list' ? <ListView wsId={ws.id} wsKey={key} base={base} sp={sp} />
          : <Overview wsId={ws.id} wsName={ws.name} base={base} />}
      </div>
    </>
  );
}

async function Overview({ wsId, wsName, base }: { wsId: string; wsName: string; base: string }) {
  const d = await studioQuery(async (q) => {
    const [releases, modules, cov, next, activity, counts, trace, defects] = await Promise.all([
      releaseSummary(q, wsId), moduleSummary(q, wsId, '0.1.0'), coverage(q, wsId), recommend(q, wsId, 60), recentActivity(q, 7), statusCounts(q, wsId), traceSummary(q, wsId), listDefects(q, wsId),
    ]);
    const waiting = await q<{ ref: string; title: string; status: string; open_dependencies: number; blocked_reason: string | null }>(
      `select ref, title, status::text, open_dependencies::int, blocked_reason from task_readiness where workspace_id = $1 and (status = 'blocked' or open_dependencies > 0) and status in ('backlog','ready','blocked') and target_release_id = (select id from releases where workspace_id = $1 and version = '0.1.0') order by ref`, [wsId]);
    return { releases, modules, cov, next, activity, counts, waiting, trace, defects };
  });
  const s1 = d.releases.find(r => r.version === '0.1.0');
  const bs = s1?.by_status ?? {};
  const acc = (bs.accepted ?? 0) + (bs.released ?? 0), rev = (bs.review ?? 0) + (bs.testing ?? 0);
  const segs: Segment[] = Object.entries(STATUS_COLOR).map(([k, c]) => ({ label: STATUS_LABEL[k], value: bs[k] ?? 0, color: c })).filter(x => x.value > 0);
  const stops = d.releases.filter(r => r.version !== 'later').map(r => ({ key: r.name.split(' ')[0], label: r.name.split(' ').slice(1).join(' ').replace(/:.*/, ''), sub: `${r.total} tasks`, done: (r.by_status.accepted ?? 0) + (r.by_status.released ?? 0), total: r.total, status: r.status, href: `${base}?view=board&release=${r.version}` }));
  const L = Object.fromEntries(PRODUCT_OVERVIEW.map(l => [l.id, l.span]));

  return (
    <Bento>
      <Cell span={L.identity} padded={false}>
        <div className="flex flex-wrap items-center gap-6 p-5">
          <span className="grid h-14 w-14 shrink-0 place-items-center rounded-xl bg-accent text-accent-fg"><Layers size={26} strokeWidth={1.75} /></span>
          <div className="min-w-0 flex-1">
            <div className="font-display text-xl font-semibold">{wsName}</div>
            <div className="text-[13px] text-muted">Internal product · current release 0.1.0 S1 Self-hosting</div>
            <div className="mt-3 max-w-md"><StackedBar segments={segs} label="S1 tasks by status" /></div>
            <div className="mt-2 flex flex-wrap gap-x-4 gap-y-1 text-xs text-muted">{segs.map(s => <span key={s.label} className="flex items-center gap-1.5"><Dot color={s.color} />{s.label} <span className="tabular text-ink">{s.value}</span></span>)}</div>
          </div>
          <div className="grid grid-cols-3 gap-6 border-l border-line pl-6 max-sm:border-0 max-sm:pl-0">
            {[[acc, 'Accepted'], [rev, 'In review'], [s1?.total ?? 0, 'In S1']].map(([v, l]) => (
              <div key={String(l)}><div className="font-display text-3xl font-semibold tabular">{v}</div><div className="text-xs text-muted">{l}</div></div>
            ))}
          </div>
        </div>
      </Cell>
      <Cell span={L.coverage} icon={Target} title="Requirements coverage">
        <div className="flex items-center gap-5">
          <Ring size={104} stroke={10} label={`${d.cov.accepted} of ${d.cov.total} requirements delivered`}
            segments={[{ label: 'Delivered', value: d.cov.accepted, color: 'var(--ok)' }, { label: 'Planned', value: d.cov.linked - d.cov.accepted, color: 'var(--accent)' }]}
            center={<div><div className="font-display text-xl font-semibold tabular">{d.cov.total ? Math.round((d.cov.linked / d.cov.total) * 100) : 0}%</div><div className="text-[9.5px] uppercase tracking-wider text-faint">traced</div></div>} />
          <div className="min-w-0 flex-1 space-y-2 text-[13px]">
            <div><span className="font-display text-lg font-semibold tabular">{d.cov.total.toLocaleString()}</span> <span className="text-muted">requirements, every one traced to a task</span></div>
            <div className="text-muted"><span className="tabular text-ink">{d.cov.accepted}</span> delivered and accepted</div>
            <div className="text-muted"><span className="tabular text-ink">{d.cov.security}</span> security-critical, <span className="tabular text-ink">{d.cov.security_accepted}</span> delivered</div>
            <div className="border-t border-line pt-2 text-xs text-faint">Plus <Link href="/studio/knowledge?category=architecture_standard" className="text-accent">{d.trace.find(t => t.requirement_type === 'standard')?.total ?? 0} governing standards</Link> that apply to all work and {d.trace.find(t => t.requirement_type === 'context')?.total ?? 0} context notes. Neither is a task.</div>
          </div>
        </div>
      </Cell>
      <Cell span={L.roadmap} icon={Map} title="Release roadmap" href={`${base}/releases`}>
        <div className="pt-1"><ReleaseTrack stops={stops} current="S1" /></div>
      </Cell>
      <Cell span={L.modules} icon={Boxes} eyebrow="S1 Self-hosting" title="Modules">
        <div className="grid gap-2 sm:grid-cols-2">
          {d.modules.map(m => {
            const Icon = MODULE_ICON[m.module] ?? Boxes;
            const state = m.accepted === m.total ? ['Done', 'var(--ok)'] : m.review > 0 ? ['In review', 'var(--warn)'] : m.blocked > 0 ? ['Waiting', 'var(--danger)'] : ['Planned', 'var(--border-strong)'];
            return (
              <Link key={m.module} href={`${base}?view=list&release=0.1.0&module=${encodeURIComponent(m.module)}&status=`} className="group rounded-lg border border-line bg-surface-2 p-3.5 hover:border-accent/50">
                <div className="flex items-start gap-3">
                  <span className="grid h-8 w-8 place-items-center rounded-md bg-accent-soft text-accent"><Icon size={16} strokeWidth={1.8} /></span>
                  <div className="min-w-0 flex-1"><div className="truncate text-[13px] font-semibold">{m.module}</div>
                    <div className="mt-0.5 flex items-center gap-1.5 text-xs text-muted"><Dot color={state[1]} />{state[0]} · {m.total} task{m.total > 1 ? 's' : ''}</div></div>
                  <span className="font-display text-sm font-semibold tabular text-muted">{m.accepted}/{m.total}</span>
                </div>
                <div className="mt-3"><Bar value={m.accepted} max={m.total} tone="ok" label={`${m.module} accepted`} thin /></div>
              </Link>
            );
          })}
        </div>
      </Cell>
      <Cell span={L.next} icon={Sparkles} title="Recommended next" href={`${base}/available-time?m=60`}>
        {d.next.length === 0 ? <p className="text-sm text-muted">Nothing ready fits in an hour.</p> : (
          <ol className="space-y-2">{d.next.slice(0, 4).map((r, i) => (
            <li key={r.task_id}><Link href={`${base}/tasks/${r.ref}`} className={cx('block rounded-lg border px-3 py-2.5 hover:border-accent/60', i === 0 ? 'border-accent/50 bg-accent-soft' : 'border-line bg-surface-2')}>
              <div className="flex items-center gap-2 text-xs text-muted"><span className="font-mono">{r.ref}</span><span>·</span><span>{r.est_founder_minutes ? `${r.est_founder_minutes}m of you` : 'agent work'}</span>{r.estimate_provisional && <Pill tone="warn">provisional</Pill>}</div>
              <div className="mt-0.5 line-clamp-1 text-[13px] font-medium">{r.title}</div>
              {r.reason && <div className="mt-0.5 line-clamp-1 text-[11px] text-faint">{r.reason}</div>}
            </Link></li>))}</ol>
        )}
      </Cell>
      <Cell span={L.review} icon={Eye} title="Review and testing">
        <div className="flex items-end gap-6">
          <div><div className="font-display text-[34px] font-semibold leading-none tabular">{d.counts.review ?? 0}</div><div className="mt-1.5 text-xs text-muted">In review</div></div>
          <div><div className="font-display text-[34px] font-semibold leading-none tabular">{d.counts.testing ?? 0}</div><div className="mt-1.5 text-xs text-muted">In testing</div></div>
          <div><div className={cx('font-display text-[34px] font-semibold leading-none tabular', d.defects.some(x => x.severity === 'critical') && 'text-danger')}>{d.defects.length}</div><div className="mt-1.5 text-xs text-muted">Open defects</div></div>
        </div>
        <p className="mt-3 text-xs text-faint">Each has an agent report attached. Verify it yourself, check off its criteria, then accept.</p>
        <Link href={`${base}?view=board&release=0.1.0`} className="mt-auto pt-3 text-xs text-accent">Open the board →</Link>
      </Cell>
      <Cell span={L.dependencies} icon={GitBranch} title={`Waiting on other work · ${d.waiting.length}`}>
        {d.waiting.length === 0 ? <p className="text-sm text-muted">Every S1 task is free to start.</p> : (
          <ul className="space-y-1">{d.waiting.slice(0, 6).map(w => (
            <li key={w.ref}><Link href={`${base}/tasks/${w.ref}`} className="flex items-center gap-2 rounded-md px-1 py-1 text-[13px] hover:bg-surface-2">
              <Dot color={w.status === 'blocked' ? 'var(--danger)' : 'var(--warn)'} /><span className="font-mono text-[11px] text-muted">{w.ref}</span><span className="min-w-0 flex-1 truncate">{w.title}</span>
              <span className="shrink-0 text-[11px] text-faint">{w.status === 'blocked' ? 'blocked' : `${w.open_dependencies} ahead`}</span></Link></li>))}</ul>
        )}
      </Cell>
      <Cell span={L.activity} icon={History} title="Recent development activity">
        <ActivityFeed items={d.activity.map(a => ({ key: a.key, when: ago(a.at), tone: a.tone, text: a.href ? <Link href={a.href} className="hover:text-accent">{a.text}</Link> : a.text }))} empty="Activity appears as work moves." />
      </Cell>
    </Bento>
  );
}

const BOARD_COLUMNS = ['backlog', 'ready', 'in_development', 'review', 'testing', 'accepted'] as const;

async function Board({ wsId, base, release }: { wsId: string; base: string; release: string }) {
  const d = await studioQuery(async (q) => ({ tasks: await listTasks(q, wsId, { release, status: '' }), facets: await taskFacets(q, wsId) }));
  const byCol = (c: string) => d.tasks.filter(t => (c === 'backlog' ? ['backlog', 'blocked', 'deferred'].includes(t.status) : c === 'accepted' ? ['accepted', 'released'].includes(t.status) : t.status === c));
  return (
    <div className="space-y-3">
      <div className="flex flex-wrap gap-1.5 px-1">
        {d.facets.releases.map(r => (
          <Link key={r.id} href={`${base}?view=board&release=${r.version}`} className={cx('rounded-full border px-3 py-1 text-xs', r.version === release ? 'border-accent bg-accent-soft text-ink' : 'border-line text-muted hover:text-ink')}>
            {r.version === 'later' ? 'Later' : `${r.name.split(' ')[0]} ${r.name.split(' ').slice(1).join(' ').replace(/:.*/, '')}`}
          </Link>
        ))}
      </div>
      <div className="-mx-1 flex snap-x gap-3 overflow-x-auto px-1 pb-3">
        {BOARD_COLUMNS.map(c => {
          const items = byCol(c);
          return (
            <section key={c} aria-label={STATUS_LABEL[c]} className="flex w-[272px] shrink-0 snap-start flex-col rounded-xl border border-line bg-surface-2/60 p-2 2xl:w-auto 2xl:min-w-0 2xl:flex-1">
              <header className="flex items-center gap-2 px-1.5 pt-1 pb-2"><Dot color={STATUS_COLOR[c]} /><h2 className="text-[13px] font-semibold">{STATUS_LABEL[c]}</h2><span className="ml-auto text-xs tabular text-faint">{items.length}</span></header>
              <div className="flex flex-col gap-2">
                {items.length === 0 && <div className="rounded-lg border border-dashed border-line px-3 py-4 text-center text-xs text-faint">Empty</div>}
                {items.map(t => <TaskCard key={t.id} t={t} href={`${base}/tasks/${t.ref}`} />)}
              </div>
            </section>
          );
        })}
      </div>
    </div>
  );
}

function TaskCard({ t, href }: { t: TaskRow; href: string }) {
  return (
    <Link href={href} className="cell block min-w-0 p-3 hover:border-accent/50">
      <div className="flex items-center gap-1.5 text-[11px] text-muted"><span className="font-mono">{t.ref}</span><span className="ml-auto"><PriorityMark p={t.priority} /></span></div>
      <div className="mt-1 line-clamp-3 text-[13px] font-medium leading-snug">{t.title}</div>
      <div className="mt-2.5 flex flex-wrap items-center gap-1.5">
        {t.status === 'blocked' && <Pill tone="danger">Blocked</Pill>}
        {t.status !== 'blocked' && t.open_dependencies > 0 && <Pill tone="warn">Waits on {t.open_dependencies}</Pill>}
        {t.needs_refinement && <Pill tone="warn">Draft</Pill>}
        {t.security_critical && <Pill tone="danger">Security</Pill>}
        {t.open_defects > 0 && <Pill tone="danger">{t.open_defects} defect{t.open_defects > 1 ? 's' : ''}</Pill>}
        {t.unblocks > 0 && <Pill>Unblocks {t.unblocks}</Pill>}
        <span className="ml-auto text-[11px] tabular text-faint">{t.est_founder_minutes != null ? `${t.est_founder_minutes}m you` : ''}</span>
      </div>
    </Link>
  );
}

async function ListView({ wsId, wsKey, base, sp }: { wsId: string; wsKey: string; base: string; sp: Record<string, string | string[] | undefined> }) {
  const s = (k: string) => (typeof sp[k] === 'string' && sp[k] ? (sp[k] as string) : undefined);
  const filter: TaskFilter = { status: typeof sp.status === 'string' ? sp.status : 'open', module: s('module'), release: s('release'), q: s('q'), security: s('security') === '1', ready: s('ready') === '1', sort: s('sort'), provisional: s('provisional') === '1', kind: s('kind'), epic: s('epic') };
  const { tasks, facets } = await studioQuery(async (q) => ({ tasks: await listTasks(q, wsId, filter), facets: await taskFacets(q, wsId) }));
  const total = Object.values(facets.counts).reduce((a, b) => a + b, 0);
  return (
    <div className="space-y-3">
      <form className="cell flex flex-wrap items-end gap-2 p-3" role="search">
        <input type="hidden" name="view" value="list" />
        <div className="w-56"><Input name="q" placeholder="Search title or ID" defaultValue={filter.q} aria-label="Search" /></div>
        <Select name="status" defaultValue={filter.status} aria-label="Status" className="w-40">
          <option value="open">Open</option><option value="">All statuses ({total})</option>
          {Object.entries(STATUS_LABEL).map(([v, l]) => <option key={v} value={v}>{l} ({facets.counts[v] ?? 0})</option>)}
        </Select>
        <Select name="release" defaultValue={filter.release ?? ''} aria-label="Release" className="w-48">
          <option value="">All releases</option>{facets.releases.map(r => <option key={r.id} value={r.version}>{r.version === 'later' ? 'Later' : `${r.version} ${r.name}`}</option>)}
        </Select>
        <Select name="module" defaultValue={filter.module ?? ''} aria-label="Module" className="w-48">
          <option value="">All modules</option>{facets.modules.map(m => <option key={m.module} value={m.module}>{m.module} ({m.n})</option>)}
        </Select>
        <Select name="kind" defaultValue={filter.kind ?? ''} aria-label="Kind" className="w-44">
          <option value="">Executable and drafts</option><option value="executable">Executable ({facets.kinds.executable})</option><option value="draft">Drafts ({facets.kinds.draft})</option>
        </Select>
        <Select name="epic" defaultValue={filter.epic ?? ''} aria-label="Epic" className="w-56">
          <option value="">All epics</option>{facets.epics.map(e => <option key={e.ref} value={e.ref}>{e.ref} {e.title} ({e.n})</option>)}
        </Select>
        <label className="flex h-9 items-center gap-1.5 text-[13px] text-muted"><input type="checkbox" name="ready" value="1" defaultChecked={filter.ready} className="accent-[var(--accent)]" /> Ready now</label>
        <label className="flex h-9 items-center gap-1.5 text-[13px] text-muted"><input type="checkbox" name="security" value="1" defaultChecked={filter.security} className="accent-[var(--accent)]" /> Security</label>
        <label className="flex h-9 items-center gap-1.5 text-[13px] text-muted"><input type="checkbox" name="provisional" value="1" defaultChecked={filter.provisional} className="accent-[var(--accent)]" /> Provisional estimates</label>
        <Button>Filter</Button>
        <details className="relative ml-auto">
          <summary className="inline-flex h-9 cursor-pointer items-center gap-1.5 rounded-md bg-accent px-3.5 text-sm font-medium text-accent-fg hover:bg-accent-hover"><Plus size={15} />New task</summary>
          <div className="cell absolute right-0 z-30 mt-2 w-[min(92vw,460px)] p-4">
            <form action={createTask} className="grid gap-3">
              <input type="hidden" name="ws" value={wsKey} /><input type="hidden" name="back" value={`${base}?view=list`} />
              <Field label="Title"><Input name="title" required maxLength={200} /></Field>
              <div className="grid grid-cols-2 gap-3"><Field label="Module"><Input name="module" list="modules" /></Field>
                <Field label="Priority"><Select name="priority" defaultValue="2"><option value="1">P1</option><option value="2">P2</option><option value="3">P3</option></Select></Field></div>
              <Field label="Description"><Textarea name="description" rows={3} /></Field>
              <datalist id="modules">{facets.modules.map(m => <option key={m.module} value={m.module} />)}</datalist>
              <Button kind="primary">Create task</Button>
            </form>
          </div>
        </details>
      </form>
      {tasks.length === 0 ? <EmptyState title="No tasks match these filters">Try All statuses, or clear the search.</EmptyState> : (
        <div className="cell">
          <Table>
            <thead><tr><Th>ID</Th><Th>Task</Th><Th>Status</Th><Th>Release</Th><Th className="text-right">Your time</Th><Th className="text-right">Engineering</Th><Th>Readiness</Th></tr></thead>
            <tbody>{tasks.map(t => (
              <tr key={t.id} className="hover:bg-surface-2">
                <Td className="whitespace-nowrap font-mono text-xs text-muted"><PriorityMark p={t.priority} /> {t.ref}</Td>
                <Td><Link href={`${base}/tasks/${t.ref}`} className="font-medium hover:text-accent">{t.title}</Link>
                  <div className="mt-0.5 flex flex-wrap items-center gap-1.5 text-xs text-muted">{t.module && <span>{t.module}</span>}{t.epic_ref && <span>· {t.epic_ref}</span>}{t.requirement_count > 0 && <span>· {t.requirement_count} req</span>}{t.needs_refinement && <Badge tone="warn">Draft</Badge>}{t.security_critical && <Badge tone="danger">Security</Badge>}</div></Td>
                <Td><StatusBadge status={t.status} /></Td>
                <Td className="whitespace-nowrap text-xs text-muted">{t.release_version === 'later' ? 'Later' : t.release_version ?? '—'}</Td>
                <Td className="text-right text-xs"><Minutes m={t.est_founder_minutes} />{t.estimate_provisional && <span title="Provisional estimate" className="ml-1 text-warn">*</span>}</Td>
                <Td className="text-right text-xs"><Minutes m={t.est_engineering_minutes} /></Td>
                <Td className="whitespace-nowrap text-xs">{t.status === 'blocked' ? <span className="text-danger">Blocked</span> : t.open_dependencies > 0 ? <span className="text-warn">Waiting on {t.open_dependencies}</span> : ['backlog', 'ready'].includes(t.status) ? <span className="text-ok">Ready</span> : <span className="text-faint">—</span>}</Td>
              </tr>))}</tbody>
          </Table>
        </div>
      )}
    </div>
  );
}
