'use client';
import { useState } from 'react';

export function CopyButton({ text, label = 'Copy' }: { text: string; label?: string }) {
  const [done, setDone] = useState(false);
  return (
    <button type="button" onClick={async () => { await navigator.clipboard.writeText(text); setDone(true); setTimeout(() => setDone(false), 1600); }}
      className="inline-flex h-9 items-center rounded-md bg-accent px-3.5 text-sm font-medium text-accent-fg hover:bg-accent-hover">
      {done ? 'Copied' : label}
    </button>
  );
}

export function DownloadButton({ text, filename, label, type = 'text/markdown' }: { text: string; filename: string; label: string; type?: string }) {
  return (
    <button type="button" onClick={() => {
      const url = URL.createObjectURL(new Blob([text], { type }));
      const a = document.createElement('a'); a.href = url; a.download = filename; a.click(); URL.revokeObjectURL(url);
    }} className="inline-flex h-9 items-center rounded-md border border-line-strong bg-surface-3 px-3.5 text-sm font-medium hover:border-accent/60">
      {label}
    </button>
  );
}
