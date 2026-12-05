import Link from 'next/link';
import { Library, Plus, Search, Lock } from 'lucide-react';
import { studioQuery } from '@/lib/ctx';
import { listKnowledge } from '@/lib/data';
import { Pill, Dot } from '@/components/cells';
import { ButtonLink, Input, EmptyState, cx } from '@/components/ui';
import { Flash } from '@/components/flash';
import { CATEGORIES, categoryLabel, categoryIcon } from './categories';

type Props = { searchParams: Promise<Record<string, string | string[] | undefined>> };
export const metadata = { title: 'Knowledge Core' };

export default async function Knowledge({ searchParams }: Props) {
  const sp = await searchParams;
  const category = typeof sp.category === 'string' && sp.category ? sp.category : undefined;
  const search = typeof sp.q === 'string' && sp.q ? sp.q : undefined;
  const [rows, all] = await studioQuery(async (q) => [await listKnowledge(q, { category, q: search }), await listKnowledge(q, {})] as const);
  const approved = all.filter(r => r.revision).length, drafts = all.filter(r => r.has_draft).length, restricted = all.filter(r => r.sensitivity === 'restricted').length;
  const counts = Object.fromEntries(CATEGORIES.map(([c]) => [c, all.filter(r => r.category === c).length]));
  const groups = CATEGORIES.map(([c, label, Icon]) => ({ c, label, Icon, items: rows.filter(r => r.category === c) })).filter(g => g.items.length);
  const chip = (href: string, active: boolean, children: React.ReactNode) => (
    <Link href={href} className={cx('inline-flex h-8 items-center gap-1.5 rounded-full border px-3 text-xs', active ? 'border-accent bg-accent-soft text-ink' : 'border-line text-muted hover:text-ink')}>{children}</Link>
  );

  return (
    <>
      <header className="flex flex-wrap items-end justify-between gap-4 px-5 pt-6 pb-4 lg:px-8 lg:pt-8">
        <div>
          <div className="text-[11px] font-semibold uppercase tracking-[0.08em] text-faint">Knowledge Core</div>
          <h1 className="mt-1 font-display text-[28px] font-semibold tracking-[-0.015em]">What the studio knows.</h1>
          <p className="mt-1 max-w-2xl text-[13px] text-muted">Decisions, standards, specs and agent instructions. Approved text is what agents receive; drafts and AI-written text wait for your approval.</p>
        </div>
        <ButtonLink href="/studio/knowledge/new" kind="primary" className="h-10"><Plus size={15} />New record</ButtonLink>
      </header>
      <Flash searchParams={searchParams} />
      <div className="space-y-5 px-3 lg:px-6">
        <div className="grid grid-cols-2 gap-3 md:grid-cols-4">
          {[[all.length, 'Records'], [approved, 'With approved text'], [drafts, 'Drafts waiting'], [restricted, 'Restricted']].map(([v, l], i) => (
            <div key={String(l)} className={cx('cell px-4 py-3.5', i === 2 && Number(v) > 0 && 'border-warn/50')}>
              <div className="font-display text-[28px] font-semibold leading-none tabular">{v}</div><div className="mt-1.5 text-xs text-muted">{l}</div>
            </div>
          ))}
        </div>
        <div className="flex flex-wrap items-center gap-2">
          <form className="relative mr-2" role="search">
            {category && <input type="hidden" name="category" value={category} />}
            <Search size={14} className="pointer-events-none absolute top-1/2 left-3 -translate-y-1/2 text-faint" />
            <Input name="q" placeholder="Search knowledge" defaultValue={search} className="h-8 w-60 rounded-full pl-8" aria-label="Search knowledge" />
          </form>
          {chip('/studio/knowledge', !category, <>All <span className="tabular text-faint">{all.length}</span></>)}
          {CATEGORIES.filter(([c]) => counts[c] > 0).map(([c, label, Icon]) => chip(`/studio/knowledge?category=${c}`, category === c, <><Icon size={12} />{label} <span className="tabular text-faint">{counts[c]}</span></>))}
        </div>
        {groups.length === 0 ? <EmptyState title={search ? 'Nothing matches that search' : 'No knowledge records yet'} action={<ButtonLink href="/studio/knowledge/new">Add a record</ButtonLink>}>Start with what you keep re-explaining to agents: architecture standards, brand rules, how you price.</EmptyState> : groups.map(g => (
          <section key={g.c}>
            <h2 className="mb-2 flex items-center gap-2 px-1 text-[13px] font-semibold text-muted"><g.Icon size={15} className="text-accent" />{g.label}</h2>
            <div className="grid gap-3 sm:grid-cols-2 xl:grid-cols-3">
              {g.items.map(r => {
                const Icon = categoryIcon(r.category);
                return (
                  <Link key={r.id} href={`/studio/knowledge/${r.id}`} className="cell group flex flex-col p-4 hover:border-accent/50">
                    <div className="flex items-start gap-3">
                      <span className="grid h-9 w-9 shrink-0 place-items-center rounded-md bg-accent-soft text-accent"><Icon size={17} strokeWidth={1.75} /></span>
                      <div className="min-w-0 flex-1">
                        <div className="line-clamp-2 text-[14px] font-semibold leading-snug">{r.title}</div>
                        <div className="mt-0.5 truncate text-[11px] text-faint">{r.workspace_key ?? 'Studio-wide'}{r.source ? ` · ${r.source}` : ''}</div>
                      </div>
                      {r.sensitivity !== 'internal' && <span className={cx('inline-flex items-center gap-1 text-[10.5px]', r.sensitivity === 'restricted' ? 'text-danger' : 'text-warn')}>{r.sensitivity === 'restricted' && <Lock size={10} />}{r.sensitivity}</span>}
                    </div>
                    <div className="mt-4 flex flex-wrap items-center gap-1.5 border-t border-line pt-3">
                      {r.revision ? <span className="flex items-center gap-1.5 text-xs text-muted"><Dot color="var(--ok)" />Approved · rev {r.revision}</span> : <span className="flex items-center gap-1.5 text-xs text-warn"><Dot color="var(--warn)" />No approved text</span>}
                      {r.has_draft && <Pill tone="info">Draft waiting</Pill>}
                      {r.origin === 'ai_generated' && <Pill tone="warn">AI-generated</Pill>}
                      {r.approved_at && <span className="ml-auto text-[11px] text-faint">{new Date(r.approved_at).toLocaleDateString('en-US', { month: 'short', day: 'numeric' })}</span>}
                    </div>
                  </Link>
                );
              })}
            </div>
          </section>
        ))}
      </div>
    </>
  );
}
