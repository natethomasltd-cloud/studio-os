export const dynamic = 'force-dynamic';
import { redirect } from 'next/navigation';
import { getSession } from '@/lib/session';
import { Button, Field, Input, Notice } from '@/components/ui';
import { setPassword } from '../../sign-in/actions';

export const metadata = { title: 'Set your password' };

export default async function Password({ searchParams }: { searchParams: Promise<Record<string, string | undefined>> }) {
  const sp = await searchParams;
  if (!(await getSession())) redirect('/sign-in');
  return (
    <main className="flex min-h-dvh items-center justify-center p-6">
      <form action={setPassword} className="w-full max-w-sm space-y-4">
        <h1 className="font-display text-xl font-semibold">Set your password</h1>
        {sp.err && <Notice tone="danger">{sp.err}</Notice>}
        <Field label="New password" hint="At least 12 characters. A passphrase works well."><Input name="password" type="password" autoComplete="new-password" minLength={12} required className="h-11 text-base" /></Field>
        <Field label="Confirm"><Input name="confirm" type="password" autoComplete="new-password" minLength={12} required className="h-11 text-base" /></Field>
        <Button kind="primary" className="h-11 w-full text-base">Save password</Button>
      </form>
    </main>
  );
}
