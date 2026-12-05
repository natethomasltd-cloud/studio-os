import { Notice } from './ui';

export async function Flash({ searchParams }: { searchParams: Promise<Record<string, string | string[] | undefined>> }) {
  const sp = await searchParams;
  const ok = typeof sp.ok === 'string' ? sp.ok : null;
  const err = typeof sp.err === 'string' ? sp.err : null;
  if (!ok && !err) return null;
  return <div className="px-6 pt-4 lg:px-8">{err ? <Notice tone="danger">{err}</Notice> : <Notice tone="ok">{ok}</Notice>}</div>;
}
