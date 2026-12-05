import { studioCtx } from '@/lib/ctx';
import { NavLink } from '@/components/nav';
import { signOut } from '../sign-in/actions';

const later = [
  ['Pipeline', 'R1'], ['Clients', 'R1'], ['Engagements', 'R1'], ['Money', 'R2'], ['Service', 'R4'],
] as const;

export default async function StudioLayout({ children }: { children: React.ReactNode }) {
  const { me, branding, session } = await studioCtx();
  return (
    <div className="flex min-h-dvh">
      <aside className="sticky top-0 hidden h-dvh w-56 shrink-0 flex-col border-r border-line bg-surface px-3 py-4 md:flex">
        <div className="mb-5 flex items-center gap-2 px-2.5">
          {branding.logo_url
            ? <img src={branding.logo_url} alt="" className="h-6 w-6 rounded-sm object-contain" />
            : <span aria-hidden className="grid h-6 w-6 place-items-center rounded-sm bg-ink text-[11px] font-bold text-bg">{branding.studio_name.slice(0, 1)}</span>}
          <span className="truncate text-sm font-semibold">{branding.studio_name}</span>
        </div>
        <nav className="flex flex-1 flex-col gap-0.5 overflow-y-auto" aria-label="Command Center">
          <NavLink href="/studio" exact>Home</NavLink>
          <div className="mt-4 mb-1 px-2.5 text-[11px] font-semibold uppercase tracking-wide text-faint">Product Development</div>
          <NavLink href="/studio/products/SOS" exact>Backlog</NavLink>
          <NavLink href="/studio/products/SOS/available-time">Available Time</NavLink>
          <NavLink href="/studio/products/SOS/releases">Releases</NavLink>
          <div className="mt-4 mb-1 px-2.5 text-[11px] font-semibold uppercase tracking-wide text-faint">Knowledge</div>
          <NavLink href="/studio/knowledge">Knowledge Core</NavLink>
          <div className="mt-4 mb-1 px-2.5 text-[11px] font-semibold uppercase tracking-wide text-faint">Customer lifecycle</div>
          {later.map(([name, rel]) => (
            <div key={name} className="flex h-8 items-center justify-between rounded-md px-2.5 text-[13px] text-faint" title={`Arrives in ${rel}; tracked in the backlog`}>
              <span>{name}</span><span className="font-mono text-[10px]">{rel}</span>
            </div>
          ))}
          <div className="mt-4 mb-1 px-2.5 text-[11px] font-semibold uppercase tracking-wide text-faint">Studio</div>
          <NavLink href="/studio/settings">Settings</NavLink>
          <NavLink href="/studio/gallery">Component gallery</NavLink>
        </nav>
        <div className="mt-4 border-t border-line px-2.5 pt-3">
          <div className="truncate text-[13px] font-medium">{me.display_name ?? me.email}</div>
          <div className="text-xs text-muted">{me.role?.replace('_', ' ')} · {session.aal === 'aal2' ? 'MFA verified' : 'MFA not verified'}</div>
          <form action={signOut}><button className="mt-2 text-xs text-muted hover:text-ink">Sign out</button></form>
        </div>
      </aside>
      <div className="min-w-0 flex-1">
        <div className="flex items-center justify-between border-b border-line bg-surface px-4 py-2 md:hidden">
          <span className="text-sm font-semibold">{branding.studio_name}</span>
          <nav className="flex gap-3 text-xs text-muted"><a href="/studio">Home</a><a href="/studio/products/SOS">Backlog</a><a href="/studio/products/SOS/available-time">Time</a><a href="/studio/knowledge">Knowledge</a></nav>
        </div>
        <main className="fade-in">{children}</main>
      </div>
    </div>
  );
}
