import { Sparkles, Filter, Users, Briefcase, Wallet, LifeBuoy, LogOut } from 'lucide-react';
import { studioCtx } from '@/lib/ctx';
import { NavLink, MobileNavLink } from '@/components/nav';
import { signOut } from '../sign-in/actions';

const LATER = [
  ['Intelligence', Sparkles, 'Later'], ['Pipeline', Filter, 'R1'], ['Clients', Users, 'R1'], ['Engagements', Briefcase, 'R1'],
  ['Money', Wallet, 'R2'], ['Service', LifeBuoy, 'R4'],
] as const;

export default async function StudioLayout({ children }: { children: React.ReactNode }) {
  const { me, branding, session, products } = await studioCtx();
  // Other product workspaces the studio builds (e.g. MissionForm), loaded by the deploy (D-52).
  const others = products.filter((p) => p.key !== 'SOS');
  const initials = (me.display_name ?? me.email).split(/\s+/).map(w => w[0]).join('').slice(0, 2).toUpperCase();
  return (
    <div className="flex min-h-dvh bg-bg">
      <aside className="sticky top-0 hidden h-dvh w-60 shrink-0 flex-col border-r border-line bg-nav px-3 py-4 md:flex">
        <div className="mb-6 flex items-center gap-2.5 px-2">
          {branding.logo_url
            ? <img src={branding.logo_url} alt="" className="h-7 w-7 rounded-md object-contain" />
            : <span aria-hidden className="grid h-7 w-7 place-items-center rounded-md bg-accent font-display text-[13px] font-bold text-accent-fg">{branding.studio_name.slice(0, 1)}</span>}
          <span className="truncate font-display text-[15px] font-semibold tracking-tight">{branding.studio_name}</span>
        </div>
        <nav className="flex flex-1 flex-col gap-0.5 overflow-y-auto" aria-label="Command Center">
          <NavLink href="/studio" icon="LayoutGrid" exact>Command Center</NavLink>
          <div className="mt-5 mb-1.5 px-2.5 text-[10.5px] font-semibold uppercase tracking-[0.08em] text-faint">Development</div>
          <NavLink href="/studio/products/SOS" icon="Code2" exact>Studio OS</NavLink>
          <NavLink href="/studio/products/SOS/available-time" icon="Clock3">Available Time</NavLink>
          <NavLink href="/studio/products/SOS/releases" icon="Rocket">Releases</NavLink>
          <NavLink href="/studio/knowledge" icon="Library">Knowledge</NavLink>
          {others.length > 0 && <div className="mt-5 mb-1.5 px-2.5 text-[10.5px] font-semibold uppercase tracking-[0.08em] text-faint">Products</div>}
          {others.map((p) => <NavLink key={p.key} href={`/studio/products/${p.key}`} icon="Boxes">{p.name}</NavLink>)}
          <div className="mt-5 mb-1.5 px-2.5 text-[10.5px] font-semibold uppercase tracking-[0.08em] text-faint">Coming next</div>
          {LATER.map(([name, Icon, rel]) => (
            <div key={name} className="flex h-9 items-center gap-2.5 rounded-lg px-2.5 text-[13px] text-faint" title={`Arrives in ${rel}. Tracked in the backlog.`}>
              <Icon size={16} strokeWidth={1.75} aria-hidden className="opacity-60" />
              <span className="flex-1">{name}</span>
              <span className="rounded-full border border-line px-1.5 text-[10px] tabular">{rel}</span>
            </div>
          ))}
          <div className="mt-5 mb-1.5 px-2.5 text-[10.5px] font-semibold uppercase tracking-[0.08em] text-faint">Studio</div>
          <NavLink href="/studio/settings" icon="Settings">Settings</NavLink>
          <NavLink href="/studio/gallery" icon="Shapes">Components</NavLink>
        </nav>
        <div className="mt-4 flex items-center gap-2.5 border-t border-line px-1.5 pt-3">
          <span className="grid h-8 w-8 shrink-0 place-items-center rounded-full bg-surface-3 text-xs font-semibold">{initials}</span>
          <div className="min-w-0 flex-1">
            <div className="truncate text-[13px] font-medium">{me.display_name ?? me.email}</div>
            <div className="truncate text-[11px] text-faint">{me.role?.replace('_', ' ')} · {session.aal === 'aal2' ? 'MFA verified' : 'No MFA this session'}</div>
          </div>
          <form action={signOut}><button aria-label="Sign out" className="grid h-8 w-8 place-items-center rounded-md text-faint hover:bg-white/[0.05] hover:text-ink"><LogOut size={15} /></button></form>
        </div>
      </aside>
      <div className="min-w-0 flex-1">
        <div className="sticky top-0 z-20 border-b border-line bg-nav/95 backdrop-blur md:hidden">
          <div className="flex items-center gap-2 px-4 pt-3"><span className="grid h-6 w-6 place-items-center rounded-md bg-accent font-display text-[11px] font-bold text-accent-fg">{branding.studio_name.slice(0, 1)}</span><span className="font-display text-sm font-semibold">{branding.studio_name}</span></div>
          <nav className="flex gap-1 overflow-x-auto px-3 py-2" aria-label="Command Center">
            <MobileNavLink href="/studio" exact>Command Center</MobileNavLink>
            <MobileNavLink href="/studio/products/SOS" exact>Studio OS</MobileNavLink>
            <MobileNavLink href="/studio/products/SOS/available-time">Time</MobileNavLink>
            <MobileNavLink href="/studio/products/SOS/releases">Releases</MobileNavLink>
            <MobileNavLink href="/studio/knowledge">Knowledge</MobileNavLink>
            {others.map((p) => <MobileNavLink key={p.key} href={`/studio/products/${p.key}`}>{p.key}</MobileNavLink>)}
          </nav>
        </div>
        <main className="fade-in mx-auto max-w-[1440px] pb-16">{children}</main>
      </div>
    </div>
  );
}
