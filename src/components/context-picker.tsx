'use client';
import { useMemo, useState } from 'react';
import { Check, Lock } from 'lucide-react';

export type ContextItem = { id: string; title: string; category: string; categoryLabel: string; sensitivity: string; revision: number; chars: number; scope: string; defaultOn: boolean };

// Context selection as toggle cards with a live size summary. The checkboxes are ordinary form fields
// (name="record"), so the server action receives exactly what's selected.
export function ContextPicker({ items }: { items: ContextItem[] }) {
  const [on, setOn] = useState<Record<string, boolean>>(() => Object.fromEntries(items.map(i => [i.id, i.defaultOn])));
  const chosen = items.filter(i => on[i.id]);
  const chars = chosen.reduce((a, i) => a + i.chars, 0);
  const groups = useMemo(() => {
    const g = new Map<string, ContextItem[]>();
    for (const i of items) g.set(i.categoryLabel, [...(g.get(i.categoryLabel) ?? []), i]);
    return [...g.entries()];
  }, [items]);
  const restricted = chosen.some(i => i.sensitivity === 'restricted');

  return (
    <div>
      <div className="mb-3 flex flex-wrap items-center gap-x-4 gap-y-1 rounded-lg bg-surface-2 px-3 py-2 text-xs text-muted" aria-live="polite">
        <span><span className="tabular font-semibold text-ink">{chosen.length}</span> of {items.length} records</span>
        <span>about <span className="tabular font-semibold text-ink">{Math.round(chars / 4).toLocaleString()}</span> tokens of context</span>
        {chars > 120000 && <span className="text-warn">That&apos;s a lot. Most agents work better with less.</span>}
        {restricted && <span className="text-danger">Includes restricted knowledge</span>}
      </div>
      <div className="space-y-4">
        {groups.map(([label, list]) => (
          <fieldset key={label}>
            <legend className="mb-1.5 text-[10.5px] font-semibold uppercase tracking-[0.08em] text-faint">{label}</legend>
            <div className="grid gap-2 sm:grid-cols-2">
              {list.map(i => (
                <label key={i.id} className={`relative flex cursor-pointer items-start gap-3 rounded-lg border px-3 py-2.5 transition-colors ${on[i.id] ? 'border-accent/70 bg-accent-soft' : 'border-line bg-surface-2 hover:border-line-strong'}`}>
                  <input type="checkbox" name="record" value={i.id} checked={!!on[i.id]} onChange={e => setOn(s => ({ ...s, [i.id]: e.target.checked }))} className="peer sr-only" />
                  <span className={`mt-0.5 grid h-4 w-4 shrink-0 place-items-center rounded-[4px] border ${on[i.id] ? 'border-accent bg-accent text-accent-fg' : 'border-line-strong'} peer-focus-visible:ring-2 peer-focus-visible:ring-[var(--ring)]`}>{on[i.id] && <Check size={11} strokeWidth={3} />}</span>
                  <span className="min-w-0 flex-1">
                    <span className="block truncate text-[13px] font-medium">{i.title}</span>
                    <span className="block text-[11px] text-faint">rev {i.revision} · {i.scope} · {i.chars < 1000 ? `${i.chars} chars` : `${Math.round(i.chars / 1000)}k chars`}</span>
                  </span>
                  {i.sensitivity !== 'internal' && <span className={`inline-flex items-center gap-1 text-[10.5px] ${i.sensitivity === 'restricted' ? 'text-danger' : 'text-warn'}`}>{i.sensitivity === 'restricted' && <Lock size={10} />}{i.sensitivity}</span>}
                </label>
              ))}
            </div>
          </fieldset>
        ))}
      </div>
    </div>
  );
}
