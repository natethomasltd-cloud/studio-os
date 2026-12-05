export const dynamic = 'force-dynamic';
import { redirect } from 'next/navigation';
import { ShieldCheck } from 'lucide-react';
import { Button, Notice, Input } from '@/components/ui';
import { getSession } from '@/lib/session';
import { verifyTotp, signOut } from '../actions';

export const metadata = { title: 'Confirm it’s you' };

export default async function Verify({ searchParams }: { searchParams: Promise<Record<string, string | undefined>> }) {
  const sp = await searchParams;
  if (!(await getSession())) redirect('/sign-in');
  return (
    <main className="flex min-h-dvh items-center justify-center p-6">
      <div className="w-full max-w-sm">
        <span className="grid h-11 w-11 place-items-center rounded-xl bg-accent-soft text-accent"><ShieldCheck size={22} /></span>
        <h1 className="mt-4 font-display text-xl font-semibold">Confirm it&apos;s you</h1>
        <p className="mt-1 text-sm text-muted">Enter the 6-digit code from your authenticator app.</p>
        <form action={verifyTotp} className="mt-5 space-y-3">
          {sp.err && <Notice tone="danger">{sp.err}</Notice>}
          {sp.next && <input type="hidden" name="next" value={sp.next} />}
          <Input name="code" inputMode="numeric" autoComplete="one-time-code" pattern="[0-9 ]{6,7}" maxLength={7} required autoFocus aria-label="Authentication code"
            className="h-14 text-center font-mono text-2xl tracking-[0.4em]" />
          <Button kind="primary" className="h-11 w-full text-base">Verify</Button>
        </form>
        <form action={signOut} className="mt-4 text-center"><button className="text-xs text-muted hover:text-ink">Use a different account</button></form>
      </div>
    </main>
  );
}
