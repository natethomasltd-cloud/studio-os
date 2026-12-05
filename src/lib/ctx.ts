import 'server-only';
import { redirect } from 'next/navigation';
import { requireSession, type Session } from './session';
import { withUser, type Query } from './db';
import { getBranding, getMe, type Branding, type Me } from './data';

// Loads the signed-in staff member for a Command Center page. Customers are sent to the portal.
export async function studioCtx(): Promise<{ session: Session; me: Me; branding: Branding }> {
  const session = await requireSession();
  const { me, branding } = await withUser(session, async (q) => ({ me: await getMe(q), branding: await getBranding(q) }));
  if (!me) redirect('/sign-in');
  if (!me.role) redirect('/portal');
  return { session, me, branding };
}

export async function studioQuery<T>(fn: (q: Query, s: Session) => Promise<T>): Promise<T> {
  const session = await requireSession();
  return withUser(session, (q) => fn(q, session));
}
