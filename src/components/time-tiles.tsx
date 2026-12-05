import Link from 'next/link';
import { cx } from './ui';

// The signature time picker. Tiles are links (?m=minutes) so it works without JavaScript and is shareable.
export const TIME_CHOICES = [[15, '15', 'min'], [30, '30', 'min'], [60, '1', 'hour'], [120, '2', 'hours'], [240, '4', 'hours']] as const;

export function TimeTiles({ base, selected, compact }: { base: string; selected?: number | null; compact?: boolean }) {
  return (
    <div className={cx('grid gap-2', compact ? 'grid-cols-5' : 'grid-cols-3 sm:grid-cols-5')}>
      {TIME_CHOICES.map(([m, n, unit]) => {
        const on = selected === m;
        return (
          <Link key={m} href={`${base}?m=${m}`} aria-current={on ? 'true' : undefined}
            className={cx('flex flex-col items-center justify-center rounded-lg border text-center transition-colors',
              compact ? 'py-2' : 'py-4',
              on ? 'border-accent bg-accent text-accent-fg' : 'border-line bg-surface-2 text-ink hover:border-accent/60')}>
            <span className={cx('font-display font-semibold leading-none tabular', compact ? 'text-lg' : 'text-[34px]')}>{n}</span>
            <span className={cx('mt-1', compact ? 'text-[10.5px]' : 'text-xs', on ? 'text-accent-fg/80' : 'text-muted')}>{unit}</span>
          </Link>
        );
      })}
    </div>
  );
}
