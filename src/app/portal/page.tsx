import { requireSession } from '@/lib/session';
import { EmptyState } from '@/components/ui';

export default async function Portal() {
  await requireSession();
  return (
    <main className="mx-auto max-w-xl p-10">
      <EmptyState title="The client portal arrives in release R1">
        You&apos;re signed in as a customer. The portal (business profile, discovery, project tracker) is planned for R1 and isn&apos;t built yet.
      </EmptyState>
    </main>
  );
}
