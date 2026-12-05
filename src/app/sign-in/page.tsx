export const dynamic = 'force-dynamic';
import { devAuthEnabled } from '@/lib/session';
import { Button, Notice } from '@/components/ui';
import { devSignIn } from './actions';

export const metadata = { title: 'Sign in' };

const users = [
  ['00000000-0000-4000-8000-000000000001', 'Founder', 'Full access. Founder acceptance needs the MFA box.'],
  ['00000000-0000-4000-8000-000000000002', 'Studio Admin', 'Everything except founder acceptance.'],
  ['00000000-0000-4000-8000-000000000003', 'Contractor', 'Sees only the Ridgeline demo engagement.'],
  ['00000000-0000-4000-8000-000000000004', 'Ridgeline owner (customer)', 'Customer view. Sees no internal work.'],
] as const;

export default function SignIn() {
  return (
    <main className="flex min-h-dvh items-center justify-center p-6">
      <div className="w-full max-w-md">
        <h1 className="text-lg font-semibold">Sign in</h1>
        {devAuthEnabled() ? (
          <form action={devSignIn} className="mt-5 space-y-4">
            <Notice tone="warn">Development sign-in with synthetic users. It is switched off in production, where Supabase sign-in with MFA replaces it (task S1-08).</Notice>
            <fieldset className="space-y-2">
              {users.map(([id, name, note], i) => (
                <label key={id} className="flex cursor-pointer items-start gap-3 rounded-md border border-line bg-surface p-3 has-[:checked]:border-accent has-[:checked]:bg-accent-soft">
                  <input type="radio" name="userId" value={id} defaultChecked={i === 0} className="mt-1 accent-[var(--accent)]" />
                  <span><span className="block text-sm font-medium">{name}</span><span className="block text-xs text-muted">{note}</span></span>
                </label>
              ))}
            </fieldset>
            <label className="flex items-center gap-2 text-sm">
              <input type="checkbox" name="mfa" className="accent-[var(--accent)]" /> Treat this session as MFA-verified (dev stand-in for a second factor)
            </label>
            <Button kind="primary" className="w-full">Sign in</Button>
          </form>
        ) : (
          <div className="mt-5"><Notice tone="info">Production sign-in isn&apos;t configured yet. It ships with task S1-08 once the Supabase project exists.</Notice></div>
        )}
      </div>
    </main>
  );
}
