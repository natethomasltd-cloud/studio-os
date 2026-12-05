import Link from 'next/link';
import type { ComponentProps, ReactNode } from 'react';

// Small, restrained component set. Square-ish corners, hairline borders, dense tables, big enough tap targets.

const cx = (...c: (string | false | null | undefined)[]) => c.filter(Boolean).join(' ');

type ButtonKind = 'primary' | 'secondary' | 'ghost' | 'danger';
const buttonBase = 'inline-flex items-center justify-center gap-1.5 rounded-md text-sm font-medium h-9 px-3.5 transition-colors disabled:opacity-50 disabled:pointer-events-none whitespace-nowrap';
const buttonKinds: Record<ButtonKind, string> = {
  primary: 'bg-accent text-accent-fg hover:bg-accent-hover',
  secondary: 'bg-surface-3 border border-line-strong text-ink hover:border-accent/60',
  ghost: 'text-muted hover:text-ink hover:bg-surface-2',
  danger: 'bg-transparent border border-danger/40 text-danger hover:bg-danger-soft',
};

export function Button({ kind = 'secondary', className, ...p }: ComponentProps<'button'> & { kind?: ButtonKind }) {
  return <button className={cx(buttonBase, buttonKinds[kind], className)} {...p} />;
}

export function ButtonLink({ kind = 'secondary', className, ...p }: ComponentProps<typeof Link> & { kind?: ButtonKind }) {
  return <Link className={cx(buttonBase, buttonKinds[kind], className)} {...p} />;
}

type Tone = 'neutral' | 'accent' | 'ok' | 'warn' | 'danger' | 'info';
const tones: Record<Tone, string> = {
  neutral: 'bg-surface-3 text-muted',
  accent: 'bg-accent-soft text-accent',
  ok: 'bg-ok-soft text-ok',
  warn: 'bg-warn-soft text-warn',
  danger: 'bg-danger-soft text-danger',
  info: 'bg-info-soft text-info',
};
export function Badge({ tone = 'neutral', children, title }: { tone?: Tone; children: ReactNode; title?: string }) {
  return <span title={title} className={cx('inline-flex items-center rounded-sm px-1.5 py-0.5 text-[11px] font-medium leading-4 whitespace-nowrap', tones[tone])}>{children}</span>;
}

export const STATUS_LABEL: Record<string, string> = {
  backlog: 'Backlog', ready: 'Ready', in_development: 'In development', blocked: 'Blocked', review: 'Review',
  testing: 'Testing', accepted: 'Accepted', released: 'Released', deferred: 'Deferred',
};
const STATUS_TONE: Record<string, Tone> = {
  backlog: 'neutral', ready: 'info', in_development: 'accent', blocked: 'danger', review: 'warn',
  testing: 'warn', accepted: 'ok', released: 'ok', deferred: 'neutral',
};
export function StatusBadge({ status }: { status: string }) {
  return <Badge tone={STATUS_TONE[status] ?? 'neutral'}>{STATUS_LABEL[status] ?? status}</Badge>;
}

export function PriorityMark({ p }: { p: number }) {
  return <span className={cx('font-mono text-xs tabular-nums', p === 1 ? 'text-ink font-semibold' : 'text-faint')} title={`Priority ${p}`}>P{p}</span>;
}

export function PageHeader({ title, eyebrow, actions, children }: { title: string; eyebrow?: ReactNode; actions?: ReactNode; children?: ReactNode }) {
  return (
    <header className="px-5 pt-6 pb-2 lg:px-8 lg:pt-8">
      <div className="flex flex-wrap items-start justify-between gap-4">
        <div className="min-w-0">
          {eyebrow && <div className="mb-1.5 text-[11px] font-semibold uppercase tracking-[0.08em] text-muted">{eyebrow}</div>}
          <h1 className="font-display text-[26px] font-semibold leading-tight tracking-[-0.01em] text-ink">{title}</h1>
          {children && <div className="mt-1.5 max-w-3xl text-sm text-muted">{children}</div>}
        </div>
        {actions && <div className="flex shrink-0 flex-wrap items-center gap-2">{actions}</div>}
      </div>
    </header>
  );
}

export function Panel({ title, actions, children, className, padded = true }: { title?: ReactNode; actions?: ReactNode; children: ReactNode; className?: string; padded?: boolean }) {
  return (
    <section className={cx('cell', className)}>
      {(title || actions) && (
        <div className="flex items-center justify-between gap-3 border-b border-line px-4 py-2.5">
          <h2 className="text-[13px] font-semibold text-ink">{title}</h2>
          {actions && <div className="flex items-center gap-2">{actions}</div>}
        </div>
      )}
      <div className={padded ? 'p-4' : ''}>{children}</div>
    </section>
  );
}

export function EmptyState({ title, children, action }: { title: string; children?: ReactNode; action?: ReactNode }) {
  return (
    <div className="flex flex-col items-start gap-2 rounded-lg border border-dashed border-line-strong px-5 py-6">
      <div className="text-sm font-medium text-ink">{title}</div>
      {children && <div className="max-w-xl text-sm text-muted">{children}</div>}
      {action && <div className="mt-1">{action}</div>}
    </div>
  );
}

export function Notice({ tone = 'info', children }: { tone?: 'info' | 'warn' | 'danger' | 'ok'; children: ReactNode }) {
  const t = { info: 'border-info/30 bg-info-soft text-ink', warn: 'border-warn/40 bg-warn-soft text-ink', danger: 'border-danger/40 bg-danger-soft text-ink', ok: 'border-ok/40 bg-ok-soft text-ink' }[tone];
  return <div role={tone === 'danger' ? 'alert' : 'status'} className={cx('rounded-md border px-3.5 py-2.5 text-sm', t)}>{children}</div>;
}

const inputBase = 'w-full rounded-md border border-line-strong bg-surface-2 px-3 text-sm text-ink placeholder:text-faint focus:border-accent focus:outline-none focus:ring-2 focus:ring-[var(--ring)]';
export function Input({ className, ...p }: ComponentProps<'input'>) {
  return <input className={cx(inputBase, 'h-9', className)} {...p} />;
}
export function Textarea({ className, ...p }: ComponentProps<'textarea'>) {
  return <textarea className={cx(inputBase, 'py-2 leading-relaxed', className)} {...p} />;
}
export function Select({ className, ...p }: ComponentProps<'select'>) {
  return <select className={cx(inputBase, 'h-9 pr-8', className)} {...p} />;
}
export function Field({ label, hint, children, htmlFor }: { label: string; hint?: ReactNode; children: ReactNode; htmlFor?: string }) {
  return (
    <label htmlFor={htmlFor} className="block">
      <span className="mb-1 block text-xs font-medium text-muted">{label}</span>
      {children}
      {hint && <span className="mt-1 block text-xs text-faint">{hint}</span>}
    </label>
  );
}

export function Table({ children }: { children: ReactNode }) {
  return <div className="overflow-x-auto"><table className="w-full border-collapse text-[13px]">{children}</table></div>;
}
export function Th({ children, className }: { children?: ReactNode; className?: string }) {
  return <th className={cx('border-b border-line px-3 py-2.5 text-left text-[11px] font-semibold uppercase tracking-[0.06em] text-faint', className)}>{children}</th>;
}
export function Td({ children, className }: { children?: ReactNode; className?: string }) {
  return <td className={cx('border-b border-line px-3 py-2 align-top', className)}>{children}</td>;
}

export function Minutes({ m, label }: { m: number | null; label?: string }) {
  if (m == null) return <span className="text-faint" title="No estimate yet">—</span>;
  const text = m === 0 ? '0' : m < 60 ? `${m}m` : `${Math.floor(m / 60)}h${m % 60 ? ` ${m % 60}m` : ''}`;
  return <span className="tabular-nums" title={label}>{text}</span>;
}

export function Kbd({ children }: { children: ReactNode }) {
  return <kbd className="rounded-sm border border-line-strong bg-surface-2 px-1 font-mono text-[11px] text-muted">{children}</kbd>;
}

export { cx };
