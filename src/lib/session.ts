import 'server-only';
import { cookies } from 'next/headers';
import { createHmac, timingSafeEqual } from 'node:crypto';
import { redirect } from 'next/navigation';

export type Session = { userId: string; aal: 'aal1' | 'aal2' };

const COOKIE = 'sos_session';

// Development sign-in works only outside production and only when explicitly enabled.
export const devAuthEnabled = () => process.env.NODE_ENV !== 'production' && process.env.STUDIO_DEV_AUTH === '1';

function secret() {
  const s = process.env.SESSION_SECRET;
  if (!s || s.length < 32) throw new Error('SESSION_SECRET must be set to at least 32 characters');
  return s;
}

function sign(payload: string) {
  return createHmac('sha256', secret()).update(payload).digest('base64url');
}

export async function writeDevSession(session: Session) {
  if (!devAuthEnabled()) throw new Error('Development sign-in is disabled');
  const payload = Buffer.from(JSON.stringify({ ...session, iat: Date.now() })).toString('base64url');
  (await cookies()).set(COOKIE, `${payload}.${sign(payload)}`, {
    httpOnly: true, sameSite: 'lax', secure: false, path: '/', maxAge: 60 * 60 * 12,
  });
}

export async function clearSession() {
  (await cookies()).delete(COOKIE);
}

export async function getSession(): Promise<Session | null> {
  const raw = (await cookies()).get(COOKIE)?.value;
  if (!raw) return null;
  if (!devAuthEnabled()) {
    // Production sign-in (Supabase Auth with MFA) replaces this branch in task S1-08.
    return null;
  }
  const [payload, sig] = raw.split('.');
  if (!payload || !sig) return null;
  const expected = Buffer.from(sign(payload));
  const given = Buffer.from(sig);
  if (expected.length !== given.length || !timingSafeEqual(expected, given)) return null;
  const data = JSON.parse(Buffer.from(payload, 'base64url').toString());
  if (Date.now() - data.iat > 12 * 60 * 60 * 1000) return null;
  return { userId: data.userId, aal: data.aal === 'aal2' ? 'aal2' : 'aal1' };
}

export async function requireSession(): Promise<Session> {
  const s = await getSession();
  if (!s) redirect('/sign-in');
  return s;
}
