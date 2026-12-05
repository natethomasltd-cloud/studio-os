export const dynamic = 'force-dynamic';
import { redirect } from 'next/navigation';
import { getSession } from '@/lib/session';
import { supabaseConfigured, supabaseKey, supabaseUrl } from '@/lib/supabase';
import { EnrollTotp } from './enroll';

export const metadata = { title: 'Set up two-step sign-in' };

export default async function Security() {
  if (!supabaseConfigured()) redirect('/sign-in');
  const session = await getSession();
  if (!session) redirect('/sign-in');
  if (session.aal === 'aal2') redirect('/studio');
  return (
    <main className="flex min-h-dvh items-center justify-center p-6">
      <div className="w-full max-w-md">
        <h1 className="font-display text-xl font-semibold">Set up two-step sign-in</h1>
        <p className="mt-1 text-sm text-muted">Studio staff confirm every sign-in with a code from an authenticator app (1Password, Google Authenticator, Microsoft Authenticator, Authy). It takes about a minute.</p>
        <EnrollTotp url={supabaseUrl()} anonKey={supabaseKey()} />
      </div>
    </main>
  );
}
