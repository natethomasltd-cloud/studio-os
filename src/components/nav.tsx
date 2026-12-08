'use client';
import Link from 'next/link';
import { usePathname } from 'next/navigation';
import { LayoutGrid, Code2, Clock3, Rocket, Library, Settings, Shapes, Boxes } from 'lucide-react';

const ICONS = { LayoutGrid, Code2, Clock3, Rocket, Library, Settings, Shapes, Boxes };
export type NavIcon = keyof typeof ICONS;

export function NavLink({ href, icon, children, exact = false, match }: { href: string; icon: NavIcon; children: React.ReactNode; exact?: boolean; match?: string }) {
  const path = usePathname();
  const Icon = ICONS[icon];
  const base = match ?? href;
  const active = exact ? path === base : path === base || path.startsWith(base + '/');
  return (
    <Link href={href} aria-current={active ? 'page' : undefined}
      className={`group flex h-9 items-center gap-2.5 rounded-lg px-2.5 text-[13px] transition-colors ${active ? 'bg-accent-soft font-medium text-ink' : 'text-muted hover:bg-white/[0.04] hover:text-ink'}`}>
      <Icon size={16} strokeWidth={1.75} className={active ? 'text-accent' : 'text-faint group-hover:text-muted'} aria-hidden />
      {children}
    </Link>
  );
}

export function MobileNavLink({ href, children, exact = false, match }: { href: string; children: React.ReactNode; exact?: boolean; match?: string }) {
  const path = usePathname();
  const base = match ?? href;
  const active = exact ? path === base : path === base || path.startsWith(base + '/');
  return <Link href={href} aria-current={active ? 'page' : undefined} className={`shrink-0 rounded-full px-3 py-1.5 text-xs ${active ? 'bg-accent-soft text-ink' : 'text-muted'}`}>{children}</Link>;
}
