'use server';
import { redirect } from 'next/navigation';
import { clearSession, devAuthEnabled, writeDevSession } from '@/lib/session';

const DEV_USERS = new Set([
  '00000000-0000-4000-8000-000000000001', '00000000-0000-4000-8000-000000000002',
  '00000000-0000-4000-8000-000000000003', '00000000-0000-4000-8000-000000000004',
]);

export async function devSignIn(form: FormData) {
  if (!devAuthEnabled()) throw new Error('Development sign-in is disabled');
  const userId = String(form.get('userId'));
  if (!DEV_USERS.has(userId)) throw new Error('Unknown development user');
  await writeDevSession({ userId, aal: form.get('mfa') === 'on' ? 'aal2' : 'aal1' });
  redirect(userId.endsWith('4') ? '/portal' : '/studio');
}

export async function signOut() {
  await clearSession();
  redirect('/sign-in');
}
