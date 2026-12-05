'use server';
import { redirect } from 'next/navigation';
import { clearSession, devAuthEnabled, writeDevSession } from '@/lib/session';
import { supabaseConfigured, supabaseServer } from '@/lib/supabase';
import { withUser } from '@/lib/db';

const DEV_USERS = new Set([
  '00000000-0000-4000-8000-000000000001', '00000000-0000-4000-8000-000000000002',
  '00000000-0000-4000-8000-000000000003', '00000000-0000-4000-8000-000000000004',
]);

const fail = (path: string, msg: string): never => redirect(`${path}?err=${encodeURIComponent(msg)}`);
const safeNext = (v: FormDataEntryValue | null) => { const s = String(v ?? ''); return s.startsWith('/') && !s.startsWith('//') ? s : null; };

export async function devSignIn(form: FormData) {
  if (!devAuthEnabled()) throw new Error('Development sign-in is disabled');
  const userId = String(form.get('userId'));
  if (!DEV_USERS.has(userId)) throw new Error('Unknown development user');
  await writeDevSession({ userId, aal: form.get('mfa') === 'on' ? 'aal2' : 'aal1' });
  redirect(userId.endsWith('4') ? '/portal' : '/studio');
}

// Where a freshly signed-in person goes: a second-factor check if they have one, enrollment if they're
// staff without one, otherwise their home.
async function routeAfterSignIn(userId: string, next: string | null): Promise<never> {
  const supabase = await supabaseServer();
  const { data: aal } = await supabase.auth.mfa.getAuthenticatorAssuranceLevel();
  if (aal?.nextLevel === 'aal2' && aal.currentLevel !== 'aal2') redirect(`/sign-in/verify${next ? `?next=${encodeURIComponent(next)}` : ''}`);
  const staff = await withUser({ userId, aal: (aal?.currentLevel as 'aal1' | 'aal2') ?? 'aal1' }, async (q) => {
    const [r] = await q<{ role: string | null }>(`select current_studio_role()::text role`);
    return Boolean(r?.role);
  });
  if (staff && aal?.currentLevel !== 'aal2') redirect('/account/security');
  redirect(next ?? (staff ? '/studio' : '/portal'));
}

export async function passwordSignIn(form: FormData) {
  if (!supabaseConfigured()) fail('/sign-in', 'Sign-in is not configured');
  const email = String(form.get('email') ?? '').trim().toLowerCase();
  const password = String(form.get('password') ?? '');
  if (!email || !password) fail('/sign-in', 'Enter your email and password');
  const supabase = await supabaseServer();
  const { data, error } = await supabase.auth.signInWithPassword({ email, password });
  // One message for every failure, so the form doesn't reveal which emails have accounts.
  if (error || !data.user) fail('/sign-in', error?.status === 429 ? 'Too many attempts. Wait a few minutes and try again.' : 'That email and password don\'t match an account.');
  await routeAfterSignIn(data.user!.id, safeNext(form.get('next')));
}

export async function verifyTotp(form: FormData) {
  const next = safeNext(form.get('next'));
  const back = `/sign-in/verify${next ? `?next=${encodeURIComponent(next)}` : ''}`;
  const code = String(form.get('code') ?? '').replace(/\s/g, '');
  if (!/^\d{6}$/.test(code)) redirect(`${back}${next ? '&' : '?'}err=${encodeURIComponent('Enter the 6-digit code from your authenticator app')}`);
  const supabase = await supabaseServer();
  const { data: factors } = await supabase.auth.mfa.listFactors();
  const totp = factors?.totp?.find(f => f.status === 'verified');
  if (!totp) redirect('/account/security');
  const { error } = await supabase.auth.mfa.challengeAndVerify({ factorId: totp!.id, code });
  if (error) redirect(`${back}${next ? '&' : '?'}err=${encodeURIComponent('That code didn\'t work. Codes change every 30 seconds; try the current one.')}`);
  const { data } = await supabase.auth.getClaims();
  await routeAfterSignIn(data!.claims.sub, next);
}

export async function setPassword(form: FormData) {
  const password = String(form.get('password') ?? '');
  if (password.length < 12) redirect(`/account/password?err=${encodeURIComponent('Use at least 12 characters')}`);
  if (password !== String(form.get('confirm') ?? '')) redirect(`/account/password?err=${encodeURIComponent('The two passwords don\'t match')}`);
  const supabase = await supabaseServer();
  const { error } = await supabase.auth.updateUser({ password });
  if (error) redirect(`/account/password?err=${encodeURIComponent(error.message)}`);
  const { data } = await supabase.auth.getClaims();
  if (!data?.claims?.sub) redirect('/sign-in');
  await routeAfterSignIn(data!.claims.sub, null);
}

export async function signOut() {
  await clearSession();
  redirect('/sign-in');
}
