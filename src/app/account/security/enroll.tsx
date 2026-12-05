'use client';
import { useState } from 'react';
import { createBrowserClient } from '@supabase/ssr';
import { Button, Input, Notice } from '@/components/ui';

// Enrollment runs in the browser so the QR code never passes through our server or logs.
export function EnrollTotp({ url, anonKey }: { url: string; anonKey: string }) {
  const [supabase] = useState(() => createBrowserClient(url, anonKey));
  const [factor, setFactor] = useState<{ id: string; qr: string; secret: string } | null>(null);
  const [code, setCode] = useState('');
  const [err, setErr] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function start() {
    setBusy(true); setErr(null);
    // Clear half-finished enrollments from earlier attempts.
    const { data: list } = await supabase.auth.mfa.listFactors();
    for (const f of list?.all ?? []) if (f.status === 'unverified') await supabase.auth.mfa.unenroll({ factorId: f.id });
    const { data, error } = await supabase.auth.mfa.enroll({ factorType: 'totp', friendlyName: `Authenticator ${new Date().toISOString().slice(0, 10)}` });
    setBusy(false);
    if (error || !data) return setErr(error?.message ?? 'Could not start setup');
    setFactor({ id: data.id, qr: data.totp.qr_code, secret: data.totp.secret });
  }

  async function verify(e: React.FormEvent) {
    e.preventDefault();
    if (!factor) return;
    setBusy(true); setErr(null);
    const { error } = await supabase.auth.mfa.challengeAndVerify({ factorId: factor.id, code: code.replace(/\s/g, '') });
    setBusy(false);
    if (error) return setErr('That code didn’t work. Codes change every 30 seconds; try the current one.');
    window.location.assign('/studio');
  }

  if (!factor) return (
    <div className="mt-5 space-y-3">
      {err && <Notice tone="danger">{err}</Notice>}
      <Button kind="primary" className="h-11 w-full text-base" onClick={start} disabled={busy}>{busy ? 'Starting…' : 'Set up authenticator app'}</Button>
    </div>
  );
  return (
    <form onSubmit={verify} className="mt-5 space-y-4">
      {err && <Notice tone="danger">{err}</Notice>}
      <ol className="space-y-4 text-sm">
        <li><span className="font-medium">1. Scan this code</span> with your authenticator app.
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src={factor.qr} alt="QR code for your authenticator app" className="mt-2 h-48 w-48 rounded-lg bg-white p-2" />
          <details className="mt-2 text-xs text-muted"><summary className="cursor-pointer">Can&apos;t scan? Enter this key instead</summary><code className="mt-1 block break-all font-mono text-ink">{factor.secret}</code></details>
        </li>
        <li><span className="font-medium">2. Enter the 6-digit code</span> it shows.
          <Input value={code} onChange={e => setCode(e.target.value)} inputMode="numeric" autoComplete="one-time-code" maxLength={7} required aria-label="Authentication code"
            className="mt-2 h-14 text-center font-mono text-2xl tracking-[0.4em]" />
        </li>
      </ol>
      <Button kind="primary" className="h-11 w-full text-base" disabled={busy}>{busy ? 'Checking…' : 'Turn on two-step sign-in'}</Button>
    </form>
  );
}
