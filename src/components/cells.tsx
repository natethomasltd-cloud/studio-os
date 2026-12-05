import Link from 'next/link';
import type { ReactNode } from 'react';
import type { LucideIcon } from 'lucide-react';
import { ArrowUpRight, Check, Lock, ShieldAlert, Circle } from 'lucide-react';
import { cx } from './ui';

// Bento building blocks. Every dashboard is a <Bento> of <Cell>s. A cell's size comes from its `span`,
// so layouts are data (see lib/layouts.ts) and can later be stored per user without touching the cells.

export type Span = { md?: 1 | 2 | 3 | 4 | 5 | 6; xl?: 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 12; rows?: 1 | 2 };
const MD: Record<number, string> = { 1: 'md:col-span-1', 2: 'md:col-span-2', 3: 'md:col-span-3', 4: 'md:col-span-4', 5: 'md:col-span-5', 6: 'md:col-span-6' };
const XL: Record<number, string> = { 2: 'xl:col-span-2', 3: 'xl:col-span-3', 4: 'xl:col-span-4', 5: 'xl:col-span-5', 6: 'xl:col-span-6', 7: 'xl:col-span-7', 8: 'xl:col-span-8', 9: 'xl:col-span-9', 10: 'xl:col-span-10', 12: 'xl:col-span-12' };

// Cells size to their content by default (items-start), so a short cell never stretches into empty space.
// Pass `stretch` where a row of cells should share one height on purpose.
export function Bento({ children, className, stretch }: { children: ReactNode; className?: string; stretch?: boolean }) {
  return <div className={cx('grid grid-cols-1 gap-3 md:grid-cols-6 xl:grid-cols-12 xl:grid-flow-row-dense', stretch ? 'items-stretch' : 'items-start', className)}>{children}</div>;
}

export function Cell({ span = {}, icon: Icon, title, eyebrow, href, action, children, className, tone, padded = true, id }: {
  span?: Span; icon?: LucideIcon; title?: ReactNode; eyebrow?: ReactNode; href?: string; action?: ReactNode;
  children: ReactNode; className?: string; tone?: 'accent' | 'warn' | 'danger'; padded?: boolean; id?: string;
}) {
  const ring = tone === 'accent' ? 'border-accent/60' : tone === 'warn' ? 'border-warn/50' : tone === 'danger' ? 'border-danger/50' : '';
  return (
    <section id={id} data-cell={id} className={cx('cell flex min-w-0 flex-col', MD[span.md ?? 6], XL[span.xl ?? 12], span.rows === 2 && 'xl:row-span-2', ring, className)}>
      {(title || Icon || action || href) && (
        <header className="flex items-center gap-2.5 px-4 pt-3.5 pb-1">
          {Icon && <Icon aria-hidden size={16} strokeWidth={1.75} className="shrink-0 text-accent" />}
          <div className="min-w-0 flex-1">
            {eyebrow && <div className="text-[10.5px] font-semibold uppercase tracking-[0.08em] text-faint">{eyebrow}</div>}
            {title && <h2 className="truncate text-[13px] font-semibold text-ink">{title}</h2>}
          </div>
          {action}
          {href && <Link href={href} aria-label={`Open ${typeof title === 'string' ? title : 'details'}`} className="grid h-7 w-7 place-items-center rounded-md text-muted hover:bg-surface-3 hover:text-ink"><ArrowUpRight size={15} /></Link>}
        </header>
      )}
      <div className={cx('flex min-h-0 flex-1 flex-col', padded && 'px-4 pt-2 pb-4')}>{children}</div>
    </section>
  );
}

// A large number with a label. `trend` is an optional small line underneath (never invented data).
export function Metric({ value, label, sub, tone }: { value: ReactNode; label: string; sub?: ReactNode; tone?: 'ok' | 'warn' | 'danger' | 'accent' }) {
  const c = tone === 'ok' ? 'text-ok' : tone === 'warn' ? 'text-warn' : tone === 'danger' ? 'text-danger' : tone === 'accent' ? 'text-accent' : 'text-ink';
  return (
    <div className="min-w-0">
      <div className={cx('font-display text-[34px] font-semibold leading-none tracking-[-0.02em] tabular', c)}>{value}</div>
      <div className="mt-2 text-[13px] text-muted">{label}</div>
      {sub && <div className="mt-0.5 text-xs text-faint">{sub}</div>}
    </div>
  );
}

export type Segment = { label: string; value: number; color: string };

// Multi-segment ring. Segments are drawn in order around the circle; the center shows `center`.
export function Ring({ segments, size = 132, stroke = 12, center, label }: { segments: Segment[]; size?: number; stroke?: number; center?: ReactNode; label: string }) {
  const total = Math.max(1, segments.reduce((a, s) => a + s.value, 0));
  const r = (size - stroke) / 2, c = 2 * Math.PI * r;
  let offset = 0;
  return (
    <div className="relative shrink-0" style={{ width: size, height: size }}>
      <svg viewBox={`0 0 ${size} ${size}`} width={size} height={size} role="img" aria-label={label} className="ring-anim -rotate-90">
        <circle cx={size / 2} cy={size / 2} r={r} fill="none" stroke="var(--surface-3)" strokeWidth={stroke} />
        {segments.filter(s => s.value > 0).map(s => {
          const len = (s.value / total) * c;
          const gap = segments.filter(x => x.value > 0).length > 1 ? 2.5 : 0;
          const el = <circle key={s.label} data-seg cx={size / 2} cy={size / 2} r={r} fill="none" stroke={s.color} strokeWidth={stroke}
            strokeDasharray={`${Math.max(0, len - gap)} ${c}`} strokeDashoffset={-offset} strokeLinecap="butt" />;
          offset += len;
          return el;
        })}
      </svg>
      {center && <div className="absolute inset-0 grid place-items-center text-center">{center}</div>}
    </div>
  );
}

export function Legend({ segments, total }: { segments: Segment[]; total?: number }) {
  return (
    <ul className="min-w-0 space-y-1.5 text-[13px]">
      {segments.map(s => (
        <li key={s.label} className="flex items-center gap-2.5">
          <span aria-hidden className="h-2.5 w-2.5 shrink-0 rounded-[3px]" style={{ background: s.color }} />
          <span className="flex-1 text-muted">{s.label}</span>
          <span className="tabular font-medium text-ink">{s.value}</span>
          {total ? <span className="w-9 text-right text-xs tabular text-faint">{Math.round((s.value / total) * 100)}%</span> : null}
        </li>
      ))}
    </ul>
  );
}

export function Bar({ value, max, tone = 'accent', label, thin }: { value: number; max: number; tone?: 'accent' | 'ok' | 'warn' | 'danger'; label: string; thin?: boolean }) {
  const pct = max > 0 ? Math.min(100, (value / max) * 100) : 0;
  return (
    <div role="progressbar" aria-label={label} aria-valuenow={value} aria-valuemin={0} aria-valuemax={max}
      className={cx('w-full overflow-hidden rounded-full bg-surface-3', thin ? 'h-1' : 'h-1.5')}>
      <div className="h-full rounded-full" style={{ width: `${pct}%`, background: `var(--${tone})` }} />
    </div>
  );
}

// One horizontal bar split by status, with labels underneath.
export function StackedBar({ segments, label }: { segments: Segment[]; label: string }) {
  const total = Math.max(1, segments.reduce((a, s) => a + s.value, 0));
  return (
    <div>
      <div role="img" aria-label={label} className="flex h-2 w-full gap-[2px] overflow-hidden rounded-full bg-surface-3">
        {segments.filter(s => s.value > 0).map(s => <div key={s.label} style={{ width: `${(s.value / total) * 100}%`, background: s.color }} />)}
      </div>
    </div>
  );
}

export const STATUS_COLOR: Record<string, string> = {
  backlog: 'var(--surface-3)', ready: 'var(--info)', in_development: 'var(--accent)', blocked: 'var(--danger)', review: 'var(--warn)',
  testing: '#c9b26a', accepted: 'var(--ok)', released: '#4f9a73', deferred: 'var(--border-strong)',
};

export function Dot({ color, pulse }: { color: string; pulse?: boolean }) {
  return <span aria-hidden className={cx('inline-block h-2 w-2 shrink-0 rounded-full', pulse && 'animate-pulse')} style={{ background: color }} />;
}

export function Pill({ children, tone = 'neutral', icon: Icon }: { children: ReactNode; tone?: 'neutral' | 'accent' | 'ok' | 'warn' | 'danger' | 'info'; icon?: LucideIcon }) {
  const t = { neutral: 'bg-surface-3 text-muted', accent: 'bg-accent-soft text-accent', ok: 'bg-ok-soft text-ok', warn: 'bg-warn-soft text-warn', danger: 'bg-danger-soft text-danger', info: 'bg-info-soft text-info' }[tone];
  return <span className={cx('inline-flex items-center gap-1 rounded-full px-2 py-0.5 text-[11px] font-medium leading-4 whitespace-nowrap', t)}>{Icon && <Icon size={11} strokeWidth={2} aria-hidden />}{children}</span>;
}

// Release roadmap: one node per release with its own progress. The current release is highlighted.
export type TrackStop = { key: string; label: string; sub: string; done: number; total: number; status: string; href?: string };
export function ReleaseTrack({ stops, current }: { stops: TrackStop[]; current: string }) {
  return (
    <ol className="grid gap-y-4" style={{ gridTemplateColumns: `repeat(${stops.length}, minmax(0, 1fr))` }}>
      {stops.map((s, i) => {
        const isCurrent = s.key === current, done = s.status === 'released';
        const pct = s.total ? s.done / s.total : 0;
        const node = (
          <div className="flex flex-col items-center text-center">
            <div className="relative flex w-full items-center">
              <span className={cx('h-px flex-1', i === 0 ? 'opacity-0' : 'bg-line-strong')} />
              <span className={cx('relative grid h-10 w-10 shrink-0 place-items-center rounded-full border font-display text-[13px] font-bold',
                done ? 'border-ok bg-ok-soft text-ok' : isCurrent ? 'border-accent bg-accent-soft text-ink' : 'border-line-strong bg-surface-2 text-muted')}>
                {done ? <Check size={16} /> : s.key}
                {isCurrent && <svg className="absolute -inset-[3px] -rotate-90" viewBox="0 0 46 46" aria-hidden><circle cx="23" cy="23" r="21.5" fill="none" stroke="var(--accent)" strokeWidth="2" strokeDasharray={`${pct * 135} 135`} /></svg>}
              </span>
              <span className={cx('h-px flex-1', i === stops.length - 1 ? 'opacity-0' : 'bg-line-strong')} />
            </div>
            <div className={cx('mt-2 text-[13px] font-medium', isCurrent ? 'text-ink' : 'text-muted')}>{s.label}</div>
            <div className="text-[11px] tabular text-faint">{s.total ? `${s.done}/${s.total} accepted` : s.sub}</div>
          </div>
        );
        return <li key={s.key}>{s.href ? <Link href={s.href} className="block rounded-lg py-1 hover:bg-surface-2">{node}</Link> : node}</li>;
      })}
    </ol>
  );
}

// Waits on → this task → unblocks, drawn as three columns joined by connectors.
export type FlowNode = { ref: string; title: string; status: string; href: string };
export function DependencyFlow({ before, self, after }: { before: FlowNode[]; self: { ref: string; title: string }; after: FlowNode[] }) {
  const Col = ({ items, empty, side }: { items: FlowNode[]; empty: string; side: 'l' | 'r' }) => (
    <div className="flex min-w-0 flex-col justify-center gap-1.5">
      {items.length === 0 ? <div className={cx('text-xs text-faint', side === 'l' ? 'text-right' : '')}>{empty}</div> : items.map(n => {
        const open = !['accepted', 'released'].includes(n.status);
        return (
          <Link key={n.ref} href={n.href} title={n.title} className={cx('group flex min-w-0 items-center gap-2 rounded-md border px-2 py-1.5 text-xs hover:border-accent/60',
            side === 'l' && open ? 'border-warn/40 bg-warn-soft' : 'border-line bg-surface-2')}>
            <Dot color={STATUS_COLOR[n.status] ?? 'var(--border)'} />
            <span className="font-mono text-[11px] text-muted">{n.ref}</span>
            <span className="min-w-0 flex-1 truncate text-ink">{n.title}</span>
          </Link>
        );
      })}
    </div>
  );
  const Link_ = () => <div aria-hidden className="flex items-center"><span className="h-px w-full bg-line-strong" /><span className="-ml-1 text-line-strong">›</span></div>;
  return (
    <div className="grid grid-cols-[minmax(0,1fr)_20px_minmax(0,0.8fr)_20px_minmax(0,1fr)] items-center gap-1">
      <Col items={before} empty="Waits on nothing" side="l" />
      <Link_ />
      <div className="rounded-md border border-accent/60 bg-accent-soft px-2.5 py-2 text-center">
        <div className="font-mono text-[11px] text-accent">{self.ref}</div>
        <div className="line-clamp-2 text-xs font-medium text-ink">{self.title}</div>
      </div>
      <Link_ />
      <Col items={after} empty="Unblocks nothing" side="r" />
    </div>
  );
}

// Vertical list of things waiting on someone, each with its own call to action.
export type QueueItem = { key: string; icon: LucideIcon; title: string; meta: string; href: string; cta: string; tone?: 'warn' | 'danger' | 'accent' };
export function ActionQueue({ items, empty }: { items: QueueItem[]; empty: ReactNode }) {
  if (!items.length) return <div className="well flex items-center gap-3 px-3.5 py-3 text-sm text-muted"><Check size={16} className="text-ok" />{empty}</div>;
  return (
    <ul className="-mx-1 flex flex-col">
      {items.map(i => {
        const Icon = i.icon;
        return (
          <li key={i.key}>
            <Link href={i.href} className="group flex items-center gap-3 rounded-lg px-1 py-2 hover:bg-surface-2">
              <span className={cx('grid h-8 w-8 shrink-0 place-items-center rounded-md', i.tone === 'danger' ? 'bg-danger-soft text-danger' : i.tone === 'warn' ? 'bg-warn-soft text-warn' : 'bg-accent-soft text-accent')}><Icon size={15} strokeWidth={1.9} /></span>
              <span className="min-w-0 flex-1"><span className="block truncate text-[13px] font-medium text-ink">{i.title}</span><span className="block truncate text-xs text-muted">{i.meta}</span></span>
              <span className="shrink-0 text-xs font-medium text-accent opacity-80 group-hover:opacity-100">{i.cta} →</span>
            </Link>
          </li>
        );
      })}
    </ul>
  );
}

export type FeedItem = { key: string; when: string; text: ReactNode; tone?: string };
export function ActivityFeed({ items, empty = 'No activity yet.' }: { items: FeedItem[]; empty?: string }) {
  if (!items.length) return <p className="text-sm text-muted">{empty}</p>;
  return (
    <ol className="relative space-y-3 before:absolute before:top-1.5 before:bottom-1.5 before:left-[3px] before:w-px before:bg-line">
      {items.map(i => (
        <li key={i.key} className="relative flex gap-3 pl-0">
          <span className="relative z-10 mt-1.5"><Dot color={i.tone ?? 'var(--border-strong)'} /></span>
          <div className="min-w-0 flex-1 text-[13px] leading-snug"><div className="text-ink">{i.text}</div><div className="text-[11px] text-faint">{i.when}</div></div>
        </li>
      ))}
    </ol>
  );
}

// Gate checklist: each condition shown as met or not, so the reason a button is unavailable is visible.
export function Gate({ items }: { items: { label: string; met: boolean; hint?: string }[] }) {
  return (
    <ul className="space-y-1.5">
      {items.map(i => (
        <li key={i.label} className="flex items-start gap-2.5 text-[13px]">
          <span className={cx('mt-0.5 grid h-4 w-4 shrink-0 place-items-center rounded-full', i.met ? 'bg-ok text-accent-fg' : 'border border-line-strong text-faint')}>
            {i.met ? <Check size={11} strokeWidth={3} /> : <Circle size={6} fill="currentColor" />}
          </span>
          <span className={i.met ? 'text-ink' : 'text-muted'}>{i.label}{!i.met && i.hint && <span className="block text-xs text-faint">{i.hint}</span>}</span>
        </li>
      ))}
    </ul>
  );
}

export function Impact({ value, max = 5 }: { value: number; max?: number }) {
  return (
    <span className="inline-flex items-center gap-0.5" role="img" aria-label={`Business impact ${value} of ${max}`}>
      {Array.from({ length: max }, (_, i) => <span key={i} className={cx('h-2.5 w-1.5 rounded-[2px]', i < value ? 'bg-accent' : 'bg-surface-3')} />)}
    </span>
  );
}

export function SecurityFlag() {
  return <Pill tone="danger" icon={ShieldAlert}>Security-critical</Pill>;
}

export function Locked({ children }: { children: ReactNode }) {
  return <span className="inline-flex items-center gap-1.5 text-xs text-faint"><Lock size={12} />{children}</span>;
}

export function TimeSplit({ founder, engineering, provisional }: { founder: number | null; engineering: number | null; provisional?: boolean }) {
  const fmt = (m: number | null) => m == null ? '—' : m === 0 ? 'None' : m < 60 ? `${m}m` : `${Math.floor(m / 60)}h${m % 60 ? ` ${m % 60}m` : ''}`;
  return (
    <div className="grid grid-cols-2 gap-2">
      <div className="well px-3 py-2.5"><div className="text-[11px] text-muted">Your time</div><div className="font-display text-xl font-semibold tabular">{fmt(founder)}</div></div>
      <div className="well px-3 py-2.5"><div className="text-[11px] text-muted">Engineering (agent)</div><div className="font-display text-xl font-semibold tabular">{fmt(engineering)}</div></div>
      {provisional && <div className="col-span-2 text-[11px] text-warn">Provisional estimate proposed by Studio OS. Correct it on the task.</div>}
    </div>
  );
}
